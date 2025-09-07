
locals {
    name = "${var.prefix}${var.environment}${var.bucket_name}"
}

resource "aws_s3_bucket" "example" {
    bucket = local.name
    tags = {
        Name        = local.name
        Environment = var.tags_environment
    }
}

output "arn" {
    value = aws_s3_bucket.example.arn
}