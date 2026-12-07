/**
<Default WebSocket API>

// WebSocket API
module "wsapi" {
    source        = "../modules/websocketaPI"
    region        = local.region
    prefix        = local.prefix
    api_name      = "wstest"
}

/** APIエンドポイント
module "wsapi_endpoint" {
    source          = "../modules/websocketapi/endpoint"
    region          = local.region
    api_id          = module.wsapi.id
    route_key       = "$connect"
    lambda          = module.lambda.wsapi_connect
    depends_on      = [ 
      module.wsapi, 
      module.lambda.wsapi_connect
    ]
}

/** APIデプロイメント
module "wsapi_deployment" {
    source   = "../modules/websocketapi/deployment"
    region   = local.region
    api_id   = module.wsapi.id
    stage    = local.environment
    trigger_redeploy = sha256(jsonencode([
      module.wsapi_endpoint,
      module.lambda.wsapi_connect
    ]))
    depends_on = [ 
      module.wsapi_endpoint 
    ]
}

*/

variable "prefix" {
  type = string
}

variable "region" {
  type = string
}

variable "api_name" {
    description = "API名"
    type = string
}

variable "route_selection_expression" {
    type = string
    default = "$request.body.action"
}