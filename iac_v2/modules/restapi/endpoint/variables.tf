/**
<Default REST API>

// API
module "rapi" {
    source      = "../modules/restapi"
    prefix      = local.prefix
    region      = local.region
    api_name    = "rest-api-test"
}

// APIエンドポイント
module "rapi_endpoint" {
    source                = "../modules/restapi/endpoint"
    api                   = module.rapi
    region                = local.region
    account_id            = local.account_id
    root                  = "endpoint01"
    lambda                = module.lambda.api_endpoint01
    method                = "GET"
    cors                  = true
    depends_on            = [ 
        module.rapi, 
        module.lambda.api_endpoint01 
    ]
}

// APIデプロイメント
module "rapi_deployment" {
    source  = "../modules/restapi/deployment"
    region  = local.region
    api     = module.rapi
    stage   = local.environment
    trigger_redeploy = sha256(jsonencode([
      module.rapi_endpoint,
      module.lambda.api_endpoint01
    ])) 
    depends_on = [ 
        module.rapi
    ]
}
*/


variable "api" {
    description = "API情報"
    type = object({
        id                  = string
        root_resource_id    = string
        arn                 = string
    })
}
variable "region" {
    description = "Resion"
    type = string
}

variable "account_id" {
    description = "account_id"
    type = string
}

variable "root" {
    description = "エンドポイントのルートパス"
    type = string
}

variable "method" {
    description = "リクエストメソッド"
    type = string
    default = "GET"
}

variable "lambda" {
    description = "Lambda関数情報"
    type = object({
        arn  = string
        name = string
    })
}

variable "authorization" {
    description = "認証設定"
    type = string
    default = "NONE"
}

variable "authorizer_id" {
    description = "Authorizer ID"
    type = string
    default = null
}

variable "cors" {
    description = "CORS設定"
    type = bool
    default = false
}