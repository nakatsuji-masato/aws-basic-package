# ----------------------------------------------------------------
# Route53 Record
# ----------------------------------------------------------------

# (var.sslがfalseの場合) Reoute53レコードの設定
resource "aws_route53_record" "www" {
    zone_id = var.route53_zone_id
    name    = var.name
    type    = var.type != null ? var.type : "A"
    ttl     = var.alias == null ? var.ttl : null
    records = var.alias == null ? var.records : null

    dynamic "alias" {
      for_each = var.alias != null ? [var.alias] : []
      content {
        name = var.alias.name
        zone_id = var.alias.zone_id
        evaluate_target_health = var.alias.evaluate_target_health
      }
    }
}