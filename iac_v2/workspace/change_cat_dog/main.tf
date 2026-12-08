/*
* ----------------------------------------------
* cat, dogアクティブ切替用WS
* Terraform Environment = change_cat_dog
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

// アカウント情報の取得
data "aws_caller_identity" "caller" {}

// ローカル変数
locals {
    environment = {
        cat = "cat"
        dog = "dog"
    }
    stage = {
        main = "main"
        stg = "stg"
    }
    domain = {
        main = "nktj2026.xyz"
        stg = "stg.nktj2026.xyz"
    }
    prefix = "debuneko"
    region = "ap-northeast-1"
    account_id = data.aws_caller_identity.caller.account_id
}

// Terraform差分データ共有S3バケット設定
// 変数値設定不可の為、リテラルで指定
terraform {
  backend "s3" {
    profile      = "debuneko"
    bucket       = "debuneko-terraform-state"
    key          = "change_cat_dog/terraform.tfstate"
    region       = "ap-northeast-1"
    encrypt      = true
    use_lockfile = true
  }
}


// AWSを使用
terraform {
    required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

// プロバイダ設定、プロファイル指定
provider "aws" {
  region = local.region
  profile = local.prefix
}

// =================================================
// 切替用SecretManagerから値を取得
// =================================================

// SecretManager取得
data "aws_secretsmanager_secret" "sm" {
    name = "${local.prefix}-deployment"
    region = local.region
}


// SecretManager Version情報取得
data "aws_secretsmanager_secret_version" "sm_version" {
    secret_id = data.aws_secretsmanager_secret.sm.id
    region = local.region
}

// アクティブの値を入れ替えしてから定義
locals {
    active = data.aws_secretsmanager_secret_version.sm_version.secret_string == local.environment.dog ? local.environment.cat : local.environment.dog
}

// =================================================
// API ID 取得
// =================================================
data "aws_api_gateway_rest_api" "api_cat" {
    name = "${local.prefix}-${local.environment.cat}-rest-api-test"
    region = local.region
}

data "aws_api_gateway_rest_api" "api_dog" {
    name = "${local.prefix}-${local.environment.dog}-rest-api-test"
    region = local.region
}

// API ID定義
locals {
    api_id = {
        cat = data.aws_api_gateway_rest_api.api_cat.id
        dog = data.aws_api_gateway_rest_api.api_dog.id
    }
}

// =================================================
// Certificate ARNの取得
// =================================================

// Certificate ARN取得 (main)
data "aws_acm_certificate" "acm_main" {
    domain = local.domain.main
    region = local.region
}

// Certificate ARN取得 (stg)
data "aws_acm_certificate" "acm_stg" {
    domain = local.domain.stg
    region = local.region
}

// Certificate ARN定義
locals {
    certificate_arn = {
        main = data.aws_acm_certificate.acm_main.arn
        stg = data.aws_acm_certificate.acm_stg.arn
    }
}

// =================================================
// APIのドメイン設定 + 切替
// =================================================

// APIドメイン設定 + 切替 (cat)
module "restapi_domain_cat" {
    source                  = "../../modules/restapi/domain"
    api_id                  = local.api_id.cat
    domain                  = local.active == local.environment.cat ? local.domain.main : local.domain.stg
    certificate_arn         = local.active == local.environment.cat ? local.certificate_arn.main : local.certificate_arn.stg
    stage                   = local.active == local.environment.cat ? local.stage.main : local.stage.stg
    depends_on = [
        data.aws_secretsmanager_secret.sm,
        data.aws_secretsmanager_secret_version.sm_version,
        data.aws_api_gateway_rest_api.api_cat,
        data.aws_api_gateway_rest_api.api_dog,
        data.aws_acm_certificate.acm_main,
        data.aws_acm_certificate.acm_stg
    ]
}

// APIドメイン設定 + 切替 (dog)
module "restapi_domain_dog" {
    source                  = "../../modules/restapi/domain"
    api_id                  = local.api_id.dog
    domain                  = local.active == local.environment.dog ? local.domain.main : local.domain.stg
    certificate_arn         = local.active == local.environment.dog ? local.certificate_arn.main : local.certificate_arn.stg
    stage                   = local.active == local.environment.dog ? local.stage.main : local.stage.stg
    depends_on = [
        data.aws_secretsmanager_secret.sm,
        data.aws_secretsmanager_secret_version.sm_version,
        data.aws_api_gateway_rest_api.api_cat,
        data.aws_api_gateway_rest_api.api_dog,
        data.aws_acm_certificate.acm_main,
        data.aws_acm_certificate.acm_stg
    ]
}

// =================================================
// 切替用SecretManagerの値を変更
// =================================================

// 切替用SecretManagerの値を変更
module "sm_change" {
    source = "../../modules/secretmanager/change"
    name = "${local.prefix}-deployment"
    region = local.region
    value = local.active
}

/**
cat, dogのアクティブを切替用のコードをここに配置する

例えば現時点で dog がアクティブとなっている場合は
以下を実施

1. APIのドメインを切り替え
    cat のAPI => sample.com に変更
    dog のAPI => sub.sample.com に変更
2. CloudFrontのドメインを切り替え
    cat のCloudFront => sample.com に変更
    dog のCloudFront => sub.sample.com に変更
3. SecretManager の値を変更してアクティブを変更 (dog -> cat)

*/