variable "environment" {
  type = string
}

locals {
  environment           = var.environment
  region                = "ap-northeast-1"
  prefix                = "nktj2025test"
  profile               = "nktj"
  backend_bucket_name   = "${local.prefix}-terraform-state"
  lambda_filePath       = "../../../lambda/archives/"
}

# プロバイダー設定
provider "aws" {
  profile   = local.profile
  region    = local.region
}

/*
module "VPC" {
  source = "./vpc"
}
# DynamoDB
module "DynamoDB" {
  source      = "./dynamodb"
  environment = var.environment
  prefix      = local.prefix
}
*/
