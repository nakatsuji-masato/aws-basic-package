// Route53のDNS検証レコードの作成 (ACM情報あり)
resource "aws_route53_record" "r53_acm_validation" {
    count   = acm ? 1 : 0
    for_each = {
        for dvo in acm.domain_validation_options :
        dvo.domain_name => {
            name   = dvo.resource_record_name
            record = dvo.resource_record_value
            type   = dvo.resource_record_type
        }
    }

    allow_overwrite = true

    zone_id = var.zone_id
    name    = each.value.name
    type    = each.value.type
    ttl     = var.ttl
    records = [ each.value.record ]
}

// DNS検証が完了して証明書が発行されるまで待機
resource "aws_acm_certificate_validation" "r53_acm_cert_validation" {
    count   = acm ? 1 : 0
    certificate_arn = var.acm.arn

    validation_record_fqdns = [
        for record in aws_route53_record.r53_acm_validation :
        record.fqdn
    ]
}

