/*
module "WebSocketAPI" {
    source = "../modules/websocketAPI"
    environment = local.environment
    prefix = local.prefix
    api_name = "wstest"
}

locals {
    WebSocketAPI_Endpoint = [
        {
            route_key = "$connect"
            lambda = module.Lambda.WebSocket_Connect            
        },
        {
            route_key = "$default"
            lambda = module.Lambda.WebSocket_Default
        },
        {
            route_key = "$disconnect"
            lambda = module.Lambda.WebSocket_Disconnect
        }
    ]
}

module "WebSocketAPI_Endpoint" {
    for_each        = { for i, key in local.WebSocketAPI_Endpoint : i => key }
    source          = "../modules/websocketApi/endpoint"
    api_id          = module.WebSocketAPI.id
    route_key       = each.value.route_key
    lambda          = each.value.lambda
}

module "WebSocketAPI_Deployment" {
    source   = "../modules/websocketApi/deployment"
    api_id   = module.WebSocketAPI.id
    stage    = "dev"
    trigger_redeploy = sha256(jsonencode(module.WebSocketAPI_Endpoint))
    depends_on = [ module.WebSocketAPI_Endpoint ]
}
*/