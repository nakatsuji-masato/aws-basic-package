# API (Rest API)の設定
module "API01" {
    source      = "../modules/restApi"
    prefix      = local.prefix
    environment = local.environment
    api_name    = "api01"
    description = "terraformでのAPIデプロイテスト"
}

# エンドポイント設定 

# Test1
module "API01_Test1" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "test1"
  lambda                = module.Lambda.Test1
#  authorization         = "AWS_IAM"
}

# Test2
module "API01_Test2" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "test2"
  lambda                = module.Lambda.Test2
  cors                  = true
#  authorization         = "AWS_IAM"
}

# Test3
module "API01_Test3" {
  source                = "../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "t3"
  method                = "POST"
  lambda                = module.Lambda.Test3
}

# APIデプロイメント
module "API01_Deployment" {
    source = "../modules/restApi/deployment"
    api = module.API01
    stage = "dev"
    lambda = [
        module.API01_Test1,
        module.API01_Test2,
        module.API01_Test3,
    ]
    depends_on = [
        module.API01_Test1.integration,
        module.API01_Test2.integration,
        module.API01_Test3.integration,
    ]
}