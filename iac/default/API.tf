# ==========================================================
# API Gateway (RestAPI)
# ==========================================================

# API (Rest API)の設定
module "API01" {
    source      = "../modules/restApi"
    prefix      = local.prefix
    environment = local.environment
    api_name    = "api01"
    description = "terraformでのAPIデプロイテスト"
}

# オーソライザー
module "API01_Authorizer" {
    source = "../modules/restApi/authorizer/cognito"
    name = "api01_authorizer"
    api_id = module.API01.id
    cognito = module.Auth01
}

# エンドポイント設定 
locals {
  api_endpoints = [
    {
      root      = "test1"
      lambda    = module.Lambda.Test1
    },
    {
      root      = "test2"
      lambda    = module.Lambda.Test2
    },
    {
      root      = "t3"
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
  ]
}

module "API01_Endpoints" {
  count                 = length(local.api_endpoints)
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = local.api_endpoints[count.index].root
  lambda                = local.api_endpoints[count.index].lambda
  method                = lookup(local.api_endpoints[count.index], "method", "GET")
  cors                  = true
  authorization         = "COGNITO_USER_POOLS"
  authorizer_id         = module.API01_Authorizer.id  
}

# APIデプロイメント
module "API01_Deployment" {
    source = "../modules/restApi/deployment"
    api = module.API01
    stage = "dev"
    trigger_redeploy = sha256(jsonencode(module.API01_Endpoints)) 
    depends_on = [
      module.API01_Endpoints
    ]
}