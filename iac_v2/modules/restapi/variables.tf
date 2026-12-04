/**
<Default Rest API>

// REST API
module "rest_api_test" {
    source      = "../modules/restapi"
    prefix      = local.prefix
    api_name    = "rest-api-test"
    region      = local.region
    description = "REST API Description Text text text text ....." // optional
}

// API Endpoint
module "rest_api_test_endpoint" {
  source                = "../modules/restapi/endpoint"
  api                   = module.rest_api_test
  region                = "ap-northeast-1"
  account_id            = "00000000000000"      // <= User Account ID
  root                  = "endpoint-1"
  lambda                = local.lambed-endpoint-1
  method                = GET
  cors                  = true
  //  authorization         = "COGNITO_USER_POOLS"
  //  authorizer_id         = module.API01_Authorizer.id  

  // 全てのLambdaと、APIが作成完了するまで待機
  depends_on            = [ module.rest_api_test, module.lambda ]
}

*/

variable "prefix" {
  type = string
}

variable "api_name" {
  description = "API名"
  type = string
}

variable "region" {
  description = "Region"
  type = string
}

variable "description" {
    description = "API説明"
    type = string
    default = ""
}