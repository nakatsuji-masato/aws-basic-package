/*
* ----------------------------------------------
* Terraform Environment = pig (Development Type)
* Author: Masato Nakatsuji
* ----------------------------------------------
*/

locals {
  prefix = "debuneko"
  environment = "pig"
  region = "ap-northeast-1"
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