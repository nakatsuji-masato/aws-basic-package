# ==========================================================
# (RestAPI) API01
# ==========================================================

module "API01" {
    source      = "../../../modules/restApi"
    prefix      = var.prefix
    environment = var.environment

    # API名
    api_name = "api01"

    # API概要
    description = "terraformでのAPIデプロイテスト"

    # エンドポイント設定
    endpoints = [
        {
            root = "t1"
            method = "GET"
            lambda = var.lambda.lambda_Test1
            # authorization = "AWS_IAM"
        },
        {
            root = "t2"
            method = "GET"
            lambda = var.lambda.lambda_Test2
            # authorization = "AWS_IAM"
        },
        {
            root    = "t3"
            method  = "GET"
            cors    = true
            lambda  = var.lambda.lambda_Test3
            # authorization = "AWS_IAM"
        }
    ]
}