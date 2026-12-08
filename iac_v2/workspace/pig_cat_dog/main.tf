/*
* ----------------------------------------------
* pig, cat, dog共用リソース管理用
* Terraform Environment = pig_cat_dog
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

/**
(補足)
※  Route53ホストゾーン作成するドメインのドメイン取得元(お名前.com等)でのネームサーバーの設定が必要
　　まずTerraform applyでRoute53ホストゾーンを作成後、
    AWSコンソール画面または本apply完了後に表示されるNSレコード情報(NS_MAIN)を
    ネームサーバー設定画面より設定する。
*/

// アカウント情報の取得
data "aws_caller_identity" "caller" {}

// ローカル変数
locals {
    stage = {
        main    = "main"
        stg     = "stg"
        dev     = "dev"
    }
    // 各ドメイン
    domain = {
        main    = "nktj2026.xyz"
        stg     = "stg.nktj2026.xyz"
        dev     = "dev.nktj2026.xyz"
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
    key          = "pig_cat_dog/terraform.tfstate"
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
// 切替用SecretManagerの設定
// =================================================

module "sm" {
    source = "../../modules/secretmanager"
    prefix = local.prefix
    region = local.region
    name = "deployment"
    default_value = "dog"
}

// =================================================
// Route53ホストゾーン
// =================================================

// Route53 Host Zone (Main)
module "route53_zone_main" {
    source = "../../modules/route53"
    environment = local.stage.main
    domain = local.domain.main
}

// Route53 Host Zone (STG)
module "route53_zone_stg" {
    source = "../../modules/route53"
    environment = local.stage.stg
    domain = local.domain.stg
}

// Route53 Host Zone (Dev)
module "route53_zone_dev" {
    source = "../../modules/route53"
    environment = local.stage.dev
    domain = local.domain.dev
}

// =================================================
// ACM証明書発行
// =================================================

// ACM Certification (Main)
module "acm_main" {
    source = "../../modules/route53/acm"
    domain = local.domain.main
    region = local.region
}

// ACM Certification (STG)
module "acm_stg" {
    source = "../../modules/route53/acm"
    domain = local.domain.stg
    region = local.region
}

// ACM Certification (Dev)
module "acm_dev" {
    source = "../../modules/route53/acm"
    domain = local.domain.dev
    region = local.region
}

// ======================================================
// Route53ルート + ACM証明書検証
// ※ 初回の設置は証明書の検証に数分～15分程度かかるので注意
// ======================================================

// route53 record ACM validate (main)
module "route53_record_acm_validate_main" {
    source = "../../modules/route53/acm_record"
    zone_id = module.route53_zone_main.zone_id
    acm = module.acm_main
    depends_on = [ 
        module.route53_zone_main, 
        module.acm_main
    ]
}

// route53 record ACM validate (STG)
module "route53_record_acm_validate_stg" {
    source = "../../modules/route53/acm_record"
    zone_id = module.route53_zone_stg.zone_id
    acm = module.acm_stg
    depends_on = [ 
        module.route53_zone_stg, 
        module.acm_stg
    ]
}

// route53 record ACM validate (dev)
module "route53_record_acm_validate_dev" {
    source = "../../modules/route53/acm_record"
    zone_id = module.route53_zone_dev.zone_id
    acm = module.acm_dev
    depends_on = [ 
        module.route53_zone_dev, 
        module.acm_dev
    ]
}

// 各NSレコード情報の出力
output "NS_MAIN" {
    value = module.route53_zone_main.name_servers
}

// ===============================================================

/**
ここには各Environment(pig, cat, dog)ごとには設置しない共用リソースのコードを設置する。
例としては下記

1. 切替用SecretManager
1. Route53ホストゾーン
2. ACM証明書
3. Route53レコード (ACM証明書検証を開始)
4. CloudFrontディストリビュージョン
等......

*/
