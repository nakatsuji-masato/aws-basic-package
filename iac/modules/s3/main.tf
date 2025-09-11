
locals {
    name = "${var.prefix}${var.environment}${var.bucket_name}"
}

# S3バケットの設定
resource "aws_s3_bucket" "s3bucket" {
    bucket = local.name
    tags = {
        Name        = local.name
        Environment = var.tags_environment
    }
}

# publicがtrueの場合、S3バケットの静的ウェブサイトホスティング設定を追加
resource "aws_s3_bucket_website_configuration" "s3_site_website" {
    count = var.public ? 1 : 0

    bucket = aws_s3_bucket.s3bucket.id

    # インデックスファイル名
    index_document {
        suffix = "index.html"
    }

    # エラーファイル名
    error_document {
        key = "error.html"
    }
}

# S3バケットのパブリックアクセスブロック設定をオフにする
resource "aws_s3_bucket_public_access_block" "s3_public_access_block" {
  bucket = aws_s3_bucket.s3bucket.id
  block_public_acls       = var.public ? false : true
  block_public_policy     = var.public ? false : true
  ignore_public_acls      = var.public ? false : true
  restrict_public_buckets = var.public ? false : true
}

# publicがtrueの場合、バケットポリシー (公開用)を追加
resource "aws_s3_bucket_policy" "s3_site_policy" {
    count = var.public ? 1 : 0
    bucket = aws_s3_bucket.s3bucket.id
    # パブリックアクセスブロックの設定が完了してからポリシーを適用する
    depends_on = [aws_s3_bucket_public_access_block.s3_public_access_block]
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect    = "Allow"
                Principal = "*"
                Action    = ["s3:GetObject"]
                Resource  = ["${aws_s3_bucket.s3bucket.arn}/*"]
            },
        ]
    })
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