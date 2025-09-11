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
