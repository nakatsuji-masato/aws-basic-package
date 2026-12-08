/*
* ----------------------------------------------
* Terraform Environment = pig (Development Type)
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

locals {
  prefix      = "debuneko"
  environment = "pig"
  region      = "ap-northeast-1"
  stage       = "dev"
  domain      = "dev.nktj2026.xyz"
}

// Terraform差分データ共有S3バケット設定
// 変数値設定不可の為、リテラルで指定
terraform {
  backend "s3" {
    profile      = "debuneko"
    bucket       = "debuneko-terraform-state"
    key          = "pig/terraform.tfstate"
    region       = "ap-northeast-1"
    encrypt      = true
    use_lockfile = true
  }
}

// 共通モジュールを実施
module "defaults" {
    source = "../../default"
    prefix = local.prefix
    region = local.region
    environment = local.environment
}

/*
// ===============================================================
// 以後、pigのみの対応
// ===============================================================

// ===============================================================
// APIドメイン設定 (pig)
// ===============================================================

// Certificate ARN取得 (dev)
data "aws_acm_certificate" "acm_dev" {
    domain = local.domain
    region = local.region
}

// APIドメイン設定 (pig)
module "restapi_domain_pig" {
    source                  = "../../modules/restapi/domain"
    api_id                  = module.defaults.api_id
    domain                  = local.domain
    certificate_arn         = data.aws_acm_certificate.acm_dev.certificate_arn
    stage                   = local.stage
    depends_on              = [ module.defaults ]
}
*/