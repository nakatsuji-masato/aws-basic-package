locals {
  name = "${var.prefix}-${var.bucket_name}"
}

# S3バケットの設定
resource "aws_s3_bucket" "s3bucket" {
  bucket = local.name
  region = var.region
  tags = {
    Name        = local.name
    Environment = var.tags_environment
  }
}

# publicがtrueの場合、S3バケットの静的ウェブサイトホスティング設定を追加
resource "aws_s3_bucket_website_configuration" "s3_site_website" {
  count = var.public ? 1 : 0
  bucket = aws_s3_bucket.s3bucket.id
  region = var.region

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
    count                   = var.public ? 1 : 0
    region                  = var.region
    bucket                  = aws_s3_bucket.s3bucket.id
    block_public_acls       = var.public_access_allow ? false : true
    block_public_policy     = var.public_access_allow ? false : true
    ignore_public_acls      = var.public_access_allow ? false : true
    restrict_public_buckets = var.public_access_allow ? false : true
}

# CORS設定
resource "aws_s3_bucket_cors_configuration" "this" {
  count  = var.cors ? 1 : 0
  region = var.region
  bucket = aws_s3_bucket.s3bucket.id

  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = var.cors_allow_method != null ? var.cors_allow_method : ["GET", "PUT", "POST", "DELETE", "HEAD"]
    allowed_origins = var.cors_allow_origins != null ? var.cors_allow_origins : ["*"]
    expose_headers  = ["ETag"]
    max_age_seconds = 3000
  }
}

