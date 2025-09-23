# ----------------------------------------------------------------
# Route53 Record (Static Web Severt)
# ----------------------------------------------------------------

# 一部のリソースを米国北部にして実施するためのエイリアス
provider "aws" {
  alias = "usa"
  profile = var.profile
  region = "us-east-1"
}

data "aws_region" "current" {}

# 専用S3バケットの設定
module "S3_Web" {
    source      = "../../s3"
    bucket_name = var.domain_name
    region      = data.aws_region.current.region
    public      = true
}

# SSL証明書をACMで作成（DNS検証）
resource "aws_acm_certificate" "cert" {
  provider                  = aws.usa
  domain_name               = var.domain_name
  validation_method         = var.validation_method

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "SSL certificate for ${var.domain_name}"
  }

  depends_on = [ module.S3_Web ]
}

# DNS検証レコードの作成
resource "aws_route53_record" "cert_validation" {
  for_each = {
    for dvo in aws_acm_certificate.cert.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      type   = dvo.resource_record_type
      record = dvo.resource_record_value
    }
  }

  provider = aws.usa
  zone_id = var.route53_zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = 60
  records = [ each.value.record ]

  depends_on = [ aws_acm_certificate.cert ]
}

# (var.sslがtrueの場合) DNS検証の完了を待つ
resource "aws_acm_certificate_validation" "cert_validation_await" {
    provider                = aws.usa
    certificate_arn         = aws_acm_certificate.cert.arn
    validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]
    depends_on = [ aws_route53_record.cert_validation ]
}

# CloudFrontディストリビュージョン作成
module "CloudFront" {
    source            = "../../cloudFront"
    enable            = var.enable
    domain            = var.domain_name
    acm_arn           = aws_acm_certificate.cert.arn
    domain_name       = "${module.S3_Web.bucket_id}.s3.${data.aws_region.current.region}.amazonaws.com"
    origin_id         = var.domain_name
    s3_bucket_id      = module.S3_Web.bucket_id
    s3_bucket_arn     = module.S3_Web.arn
    create_s3_policy  = true
    functions         = var.functions
    geo_restriction   = var.geo_restriction
    # ログ出力
    logging = {
      include_cookies = true
      prefix = "logs/"
    }
    depends_on    = [ aws_acm_certificate_validation.cert_validation_await ]
}

# Aレコードの設定
module "A_Record" {
    source                      = "../record"
    route53_zone_id             = var.route53_zone_id
    name                        = var.domain_name
    ttl                         = var.ttl
    alias = {
        name                    = module.CloudFront.domain_name
        zone_id                 = module.CloudFront.zone_id
        evaluate_target_health  = true
    }
    depends_on = [ module.CloudFront ]
}