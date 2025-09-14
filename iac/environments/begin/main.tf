#-----------------------------------------------------------------
# 初期設定用
#-----------------------------------------------------------------

locals {
  region                = "ap-northeast-1"
  prefix                = "nktj2025test"
  profile               = "nktj"
  domain                = "nktj2025.xyz"
  backend_bucket_name   = "${local.prefix}-terraform-state"
}

# プロバイダー設定
provider "aws" {
  profile   = local.profile
  region    = local.region
}

# tfstate用バケット作成
resource "aws_s3_bucket" "tfstate" {
    bucket      = local.backend_bucket_name
    lifecycle {
        create_before_destroy = false
    }
}

# tfstate共有用S3バケットが存在しない場合はバケット作成
resource "aws_route53_zone" "zone" {
    name = local.domain

    lifecycle {
      create_before_destroy = false
    }
}

output "name_servers" {
  description = "Name servers for the hosted zone"
  value       = aws_route53_zone.zone.name_servers
}