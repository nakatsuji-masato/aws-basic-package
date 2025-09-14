variable "environment" {
  type = string
}

locals {
  region                = "ap-northeast-1"
  prefix                = "nktj2025test"
  profile               = "nktj"
  backend_bucket_name   = "${local.prefix}-terraform-state"
}

# プロバイダー設定
provider "aws" {
  profile   = local.profile
  region    = local.region
}

/*
# S3
module "S3" {
  source      = "./s3"
  environment = var.environment
  prefix      = local.prefix
  region      = local.region
}
*/


/*
# Route53
module "Route53" {
  source  ="./route53"
  profile = local.profile
  s3_domain_name = module.S3.S3Web.website_domain
  s3_bucket_id = module.S3.S3Web.bucket_id
  s3_bucket_arn = module.S3.S3Web.arn
}

/*
module "VPC" {
  source = "./vpc"
}

# Lambda Functions
module "lambda" {
  source      = "./lambda"
  environment = var.environment
  prefix      = local.prefix
}

# API
module "API" {
  source      = "./api"
  environment = var.environment
  prefix      = local.prefix
  lambda      = module.lambda
  # custom_domain = module.Route53.API_custom_domain
}
/*


# DynamoDB
module "DynamoDB" {
  source      = "./dynamodb"
  environment = var.environment
  prefix      = local.prefix
}

module "Cognito" {
  source      = "./cognito"
  environment = var.environment
  prefix      = local.prefix
}
*/
