/*
* ----------------------------------------------
* 初期対応用Terraform
* ※ 初回はこれを必ずapplyしてください
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

locals {
  prefix = "debuneko"
  region = "ap-northeast-1"
}

// プロバイダ設定 (AWS)
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

// プロファイル、リージョン指定
provider "aws" {
  region = local.region
  profile = local.prefix
}

// Terraform差分データ共有S3バケットの作成
resource "aws_s3_bucket" "debuneko_tf_data_s3_bucket" {
  bucket = "${local.prefix}-terraform-state"
  region = local.region
  tags = {
    Name        = "${local.prefix}-terraform-state"
    Environment = local.region
  }
}

// AWS S3バケットでバージョニング（Versioning）を有効
resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.debuneko_tf_data_s3_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

// S3バケットに保存するデータの暗号化
resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.debuneko_tf_data_s3_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

// S3バケットに保存するデータのアクセス設定
resource "aws_s3_bucket_public_access_block" "state" {
  bucket = aws_s3_bucket.debuneko_tf_data_s3_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}