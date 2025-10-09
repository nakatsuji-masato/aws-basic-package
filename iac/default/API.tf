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

# Test1
module "API01_Test1" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "test1"
  lambda                = module.Lambda.Test1
  authorization         = "COGNITO_USER_POOLS"
  authorizer_id         = module.API01_Authorizer.id
}

# Test2
module "API01_Test2" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "test2"
  lambda                = module.Lambda.Test2
  cors                  = true
  authorization         = "COGNITO_USER_POOLS"
  authorizer_id         = module.API01_Authorizer.id
}

# Test3
module "API01_Test3" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "t3"
  method                = "POST"
  lambda                = module.Lambda.Test3
  authorization         = "COGNITO_USER_POOLS"
  authorizer_id         = module.API01_Authorizer.id
}

# send_mail_test
module "API01_SendMailTest" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "send_mail_test"
  lambda                = module.Lambda.send_mail_test
  method                = "POST"
  cors                  = true
  authorization         = "COGNITO_USER_POOLS"
  authorizer_id         = module.API01_Authorizer.id
}

module "API01_SendSnsTest" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "send_sns_test"
  lambda                = module.Lambda.send_sns_test
  method                = "POST"
  cors                  = true
  authorization         = "COGNITO_USER_POOLS"
  authorizer_id         = module.API01_Authorizer.id  
}

# APIデプロイメント
module "API01_Deployment" {
    source = "../modules/restApi/deployment"
    api = module.API01
    stage = "dev"
    trigger_redeploy = sha256(jsonencode([
        module.Lambda.Test1,
        module.Lambda.Test2,
        module.Lambda.Test3,
        module.Lambda.send_mail_test,
        module.Lambda.send_sns_test,
    ])) 
    depends_on = [
        module.API01_Test1.integration,
        module.API01_Test2.integration,
        module.API01_Test3.integration,
        module.API01_SendMailTest.integration,
        module.API01_SendSnsTest.integration,
    ]
}