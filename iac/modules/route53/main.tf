# ----------------------------------------------------------------
# Route 53 Hosted Zone
# ----------------------------------------------------------------

resource "aws_route53_zone" "r53" {
    name = var.domain

    tags = {
        Environment = var.tag_environment
        ManagedBy   = var.tag_ManagedBy
    }
}

# ----------------------------------------------------------------
# Route 53 A Record
# ----------------------------------------------------------------
resource "aws_route53_record" "www" {
    for_each = { for index, f in var.records : index => f }
    zone_id = aws_route53_zone.r53.zone_id
    name    = each.value.name
    type    = each.value.type
    ttl     = each.value.ttl
    records = each.value.records
}