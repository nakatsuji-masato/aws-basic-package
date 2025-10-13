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

# Route53ホストゾーン設定
resource "aws_route53_zone" "zone" {
    name = local.domain

    lifecycle {
      create_before_destroy = false
    }
}

# 完了後にネームサーバー情報を表示
# お名前.com等で取得したドメインはその管理画面にて下記表示されたネームサーバー情報を設定
output "name_servers" {
  description = "Name servers for the hosted zone"
  value       = aws_route53_zone.zone.name_servers
}