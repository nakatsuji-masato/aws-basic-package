# ----------------------------------------------------------------
# Route53 Record (Rest API)
# ----------------------------------------------------------------

# SSL証明書をACMで作成（DNS検証）
resource "aws_acm_certificate" "cert" {
  domain_name               = var.name
  validation_method         = var.validation_method

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "SSL certificate for ${var.name}"
  }

  depends_on = [ var.api ]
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

  zone_id = var.route53_zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = 60
  records = [ each.value.record ]
}

# DNS検証の完了を待つ
resource "aws_acm_certificate_validation" "cert_validation_await" {
    certificate_arn         = aws_acm_certificate.cert.arn
    validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]
    depends_on = [ aws_route53_record.cert_validation ]
}

# API Gateway にカスタムドメインを設定
resource "aws_api_gateway_domain_name" "api_domain" {    
    domain_name               = var.name
    regional_certificate_arn  = aws_acm_certificate.cert.arn
    endpoint_configuration {
        types = [ "REGIONAL" ]
    }
    depends_on = [ aws_acm_certificate_validation.cert_validation_await ]
}

# レコード設定
resource "aws_route53_record" "api_record" {

    zone_id     = var.route53_zone_id
    name        = var.name
    type        = "A"

    alias {
        name                   = aws_api_gateway_domain_name.api_domain.regional_domain_name
        zone_id                = aws_api_gateway_domain_name.api_domain.regional_zone_id
        evaluate_target_health = false
    }

    depends_on = [ aws_api_gateway_domain_name.api_domain ]
}

# (ドメインがある場合) API Gatewayとカスタムドメインを結び付け
resource "aws_api_gateway_base_path_mapping" "mapping" {
  api_id      = var.api.id
  stage_name  = var.stage
  domain_name = aws_api_gateway_domain_name.api_domain.domain_name
  depends_on = [ 
    var.api, 
    aws_api_gateway_domain_name.api_domain 
  ]
}
