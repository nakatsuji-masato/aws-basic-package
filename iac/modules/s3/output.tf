output "bucket" {
    value = aws_s3_bucket.s3bucket.bucket
}

output "bucket_id" {
    value = aws_s3_bucket.s3bucket.id
}

output "arn" {
    value = aws_s3_bucket.s3bucket.arn
}

output "website_domain" {
    description = "WebSite Domain"
    value       = var.public ? aws_s3_bucket_website_configuration.s3_site_website[0].website_domain : null
}

output "hosted_zone_id" {
    description = "Hosted Zone ID"
    value       = aws_s3_bucket.s3bucket.hosted_zone_id
}