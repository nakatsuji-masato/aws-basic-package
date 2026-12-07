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

// APIデプロイメント
module "rest_api_test_deployment" {
    source  = "../modules/restapi/deployment"
    region  = local.region
    api     = module.rest_api_test
    stage   = local.environment
    // LambdaとAPIエンドポイントの差分(sha256)の変化した際にトリガー実施
    trigger_redeploy = sha256(jsonencode([
      module.rest_api_test_endpoint,
      module.lambda
    ]))
    // 全てのAPIエンドポイントが作成完了するまで待機
    depends_on = [ module.rest_api_test_endpoint ]
}

Case1. SSL証明書付きドメインを指定したい場合

    まずRestAPIモジュールより前に下記追加

    module "route53" {
      source = "../modules/route53"
      domain = "yamada.com"
      environment = local.environment
    }

    module "route53_acm" {
      source = "../modules/route53/acm"
      domain = "www.yamada.com"
    }

    module "route53_acm_record" {
      source = "../modules/route53/acm_recode"
      zone_id = module.route53.zone_id
      acm = module.route53_acm 
    }

    次にRestAPIモジュール設定の下に下記を追加

    // RestAPIドメイン設定
    module "rest_api_domain" {
        source = "../modules/restapi/domain"
        api_id = module.rest_api_test.id
        domain = "api.example.com"
        certificate_arn = route35_acm_record.certificate_arn
        stage = local.environment
        depends_on = [
          module.route53_acm_record   // ACM証明書検証が完了するまでは待機
        ]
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