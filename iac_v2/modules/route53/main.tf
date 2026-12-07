resource "aws_route53_zone" "r53_zone" {
    name = var.domain

    tags = {
        Name        = var.domain
        Environment = var.environment
    }
}

