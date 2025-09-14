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
resource "aws_acm_certificate_validation" "cert_validation" {
    certificate_arn         = aws_acm_certificate.cert.arn
    validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]
}

# API Gateway にカスタムドメインを設定
resource "aws_api_gateway_domain_name" "api_domain" {    
    domain_name               = var.name
    regional_certificate_arn  = aws_acm_certificate.cert.arn
    endpoint_configuration {
        types = [ "REGIONAL" ]
    }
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
}

output "custom_domain" {
    value = aws_api_gateway_domain_name.api_domain
}