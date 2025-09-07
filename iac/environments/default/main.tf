variable "environment" {
    type = string
}

locals {
  region = "ap-northeast-1"
  prefix = "xxxxx"
}

# provider
provider "aws" {
  profile   = "nktj"
  region    = local.region
}

# S3
module "S3" {
  source      = "./s3"
  environment = var.environment
  prefix      = local.prefix
  region      = local.region
}

# Route53
module "Route53" {
  source  ="./route53"
  alias_name = module.S3.S3Web.website_domain
  alias_zone = module.S3.S3Web.hosted_zone_id
}

# VPC
module "VPC" {
  source = "./vpc"
}

/*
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
}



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
