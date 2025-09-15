# ----------------------------------------------------------------
# Route53 Record (Web)
# ----------------------------------------------------------------

variable "route53_zone_id" {
  description = "Route53 Zone ID"
  type = string
}

variable "name" {
  description = "レコード名"
  type = string
}

variable "profile" {
  type = string
  default = null
}

variable "validation_method" {
  description = "検証方法 (DNS, EMAIL)"
  type = string
  default = "DNS"
}

# 一部のリソースを米国北部にして実施するためのエイリアス
provider "aws" {
  alias = "usa"
  profile = var.profile
  region = "us-east-1"
}

# (var.sslがtrueの場合) SSL証明書をACMで作成（DNS検証）
resource "aws_acm_certificate" "cert" {
  provider                  = aws.usa
  domain_name               = var.name
  validation_method         = var.validation_method

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "SSL certificate for ${var.name}"
  }
}

# (var.sslがtrueの場合) DNS検証レコードの作成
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
}

# (var.sslがtrueの場合) DNS検証の完了を待つ
resource "aws_acm_certificate_validation" "cert_validation" {
    provider                = aws.usa
    certificate_arn         = aws_acm_certificate.cert.arn
    validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]
}

# 上記リソースが永久に回っている場合は下記を確認
# ドメイン取得したサービス(お名前.com等)でネームサーバー設定がAWSのになっていないor違うのになっている場合は設定しなおす