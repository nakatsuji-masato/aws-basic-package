locals {
  name = "${var.prefix}_${var.environment}_${var.api_name}"
}

# REST API
resource "aws_api_gateway_rest_api" "example_api" {
  name        = local.name
  description = var.description
}

# エンドポイント設定
module "RestApiRoots" {
  for_each              = { for f in var.endpoints : f.root => f }
  source                = "../restApiRoots"
  api_id                = aws_api_gateway_rest_api.example_api.id
  api_root_resource_id  = aws_api_gateway_rest_api.example_api.root_resource_id
  api_execution_arn     = aws_api_gateway_rest_api.example_api.execution_arn 
  root                  = each.value.root
  method                = lookup(each.value, "method", "POST")
  lambda_arn            = each.value.lambda.arn
  lambda_name           = each.value.lambda.name
  authorization         = lookup(each.value, "authorization", "NONE")
  cors                  = each.value.cors != null ? each.value.cors : false
}

# デプロイメント
resource "aws_api_gateway_deployment" "api_deployment" {
  depends_on = [ module.RestApiRoots.integration ]
  rest_api_id = aws_api_gateway_rest_api.example_api.id
  triggers = {
    redeploy = timestamp()
  }
}

# ステージ作成
resource "aws_api_gateway_stage" "api_stage" {
  stage_name    = var.stage
  rest_api_id   = aws_api_gateway_rest_api.example_api.id
  deployment_id = aws_api_gateway_deployment.api_deployment.id
  lifecycle {
    create_before_destroy = true    
  }
}
