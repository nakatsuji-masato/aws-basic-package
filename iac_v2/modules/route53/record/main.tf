// Route53レコードの作成 (ACM情報なし)
resource "aws_route53_record" "r53_record" {
    count   = acm ? 0 : 1
    zone_id = var.zone_id
    name    = var.record_domain
    type    = var.type
    ttl     = var.ttl 
    records = var.records
}