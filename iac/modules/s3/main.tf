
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