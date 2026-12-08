// ##############################################################
// 共通処理 (main)
// ##############################################################

// ##############################################################
// initialize
// ##############################################################

// アカウント情報の取得
data "aws_caller_identity" "caller" {}

// ローカル変数
locals {
  // 定数用
  const = {
    pig = "pig"
    cat = "cat"
    dog = "dog"
  }
  prefix = "${var.prefix}-${var.environment}"
  region = var.region
  environment = var.environment
  lambda_filePath = "../../../lambda/archives/"
  account_id = data.aws_caller_identity.caller.account_id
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
  profile = var.prefix
}

// ##############################################################
// S3 bucket
// ##############################################################

// S3バケット作成
module "s3" {
  source = "../modules/s3"
  prefix = local.prefix
  region = local.region
  bucket_name = "test-bucket"
  tags_environment = local.environment
}

// ##############################################################
//  Lambda Function List
// ##############################################################

locals {
  lambdas = {
    test1 = {
      name: "test1",
      description: "test1 description text text text.....",
    },
    test2 = {
      name: "test2",
    }
  }
}

// Lambda関数作成
module "Lambda" {
    source              = "../modules/lambda"
    for_each            = local.lambdas
    prefix              = local.prefix
    filePath            = local.lambda_filePath
    function_name       = each.value.name
    region              = local.region
    description         = lookup(each.value, "description", null)
    memorySize          = lookup(each.value, "memorySize", null)
    policyStatements    = lookup(each.value, "policyStatements", null)
}

// ##############################################################
// Cognito
// ##############################################################

/*
module "api-authorization" {
    source                  = "../modules/cognito"
    prefix                  = local.prefix
    region                  = local.region
    environment             = local.environment
    name                    = "api-auth-test"
//    post_authentication     = module.Lambda.cognito_post_authentication
//    access_s3               = module.S3_Test
//    mfa_configuration       = "OPTIONAL"
//    mfa_sms                 = true
  //  mfa_totp                = true
//    depends_on              = [ module.Lambda ]
}
*/

// ##############################################################
//  Rest API + Endpoint 
// ##############################################################

// REST API
module "rest_api_test" {
    source      = "../modules/restapi"
    prefix      = local.prefix
    api_name    = "rest-api-test"
    region      = local.region
    description = "REST API Description Text text text text ....."
}

/*
// APIオーソライザー
module "API01_Authorizer" {
    source = "../modules/restapi/authorizer/cognito"
    name = "rest-api-authorizer"
    api_id = module.rest_api_test
    cognito = module.api-authorization
}
*/

// エンドポイント設定 
locals {
  api_endpoints = {
    test1 = {
      root      = "test1"
      lambda    = module.Lambda.test1
    },
    test2 = {
      root      = "test2"
      lambda    = module.Lambda.test2
    },
    /*
    {
      root      = "test3"
      method    = "POST"
      lambda    = module.Lambda.Test3
    },
    {
      root      = "send_mail_test"
      method    = "POST"
      lambda    = module.Lambda.send_mail_test
    },
    {
      root      = "send_sns_test"
      method    = "POST"
      lambda    = module.Lambda.send_sns_test
    }
    */
  }
}

module "rest_api_test_endpoint" {
  for_each              = local.api_endpoints
  source                = "../modules/restapi/endpoint"
  api                   = module.rest_api_test
  region                = local.region
  account_id            = local.account_id
  root                  = each.value.root
  lambda                = each.value.lambda
  method                = lookup(each.value, "method", "GET")
  cors                  = true

  //  authorization         = "COGNITO_USER_POOLS"
  //  authorizer_id         = module.API01_Authorizer.id  

  // 全てのLambdaと、APIが作成完了するまで待機
  depends_on            = [ module.rest_api_test, module.Lambda ]
}

// APIデプロイメント
module "rest_api_test_deployment" {
    source  = "../modules/restapi/deployment"
    region  = local.region
    api     = module.rest_api_test
    stage   = local.environment
    // LambdaとAPIエンドポイントの差分(sha256)の変化した際にトリガー実施
    trigger_redeploy = sha256(jsonencode([
      module.rest_api_test_endpoint,
      module.Lambda
    ])) 
    
    // 全てのAPIエンドポイントが作成完了するまで待機
    depends_on = [ module.rest_api_test_endpoint ]
}
