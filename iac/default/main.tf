variable "environment" {
    type = string
}

locals {
  region = "ap-northeast-1"
  prefix = "xxxxx"
  profile = "nktj"
}

# provider
provider "aws" {
  profile   = local.profile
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
  profile = local.profile
  s3_domain_name = module.S3.S3Web.website_domain
  s3_bucket_id = module.S3.S3Web.bucket_id
  s3_bucket_arn = module.S3.S3Web.arn
 # alias_zone = module.S3.S3Web.hosted_zone_id
}

/*
module "VPC" {
  source = "./vpc"
}
*/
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
