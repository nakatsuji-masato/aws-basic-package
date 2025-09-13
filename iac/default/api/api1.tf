# ==========================================================
# (RestAPI) API01
# ==========================================================

# API設定
module "API01" {
    source      = "../../modules/restApi"
    prefix      = var.prefix
    environment = var.environment

    # API名
    api_name = "api01"

    # API概要
    description = "terraformでのAPIデプロイテスト"
}

# エンドポイント設定 

# Test1
module "API01_Test1" {
  source                = "../../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "test1"
  lambda                = var.lambda.lambda_Test1
}

# Test2
module "API01_Test2" {
  source                = "../../modules/restApi/endpoint"
  api                   = module.API01
  root                  = "test2"
  lambda                = var.lambda.lambda_Test2
  cors                  = true
}

# APIデプロイメント

module "API01_Deployment" {
    source = "../../modules/restApi/deployment"
    api = module.API01
    stage = "dev"
    depends_on = [
        module.API01_Test1.integration,
        module.API01_Test2.integration,
    ]
}