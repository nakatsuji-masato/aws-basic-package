# WebSocket APIのデプロイ
resource "aws_apigatewayv2_deployment" "websocket_deployment" {
  api_id = var.api_id
  region = var.region
  triggers = {
    redeploy = var.trigger_redeploy != null ? var.trigger_redeploy : timestamp()
  }
}

# WebSocket APIのステージ作成
resource "aws_apigatewayv2_stage" "websocket_stage" {
  api_id        = var.api_id
  region        = var.region
  name          = var.stage
  description   = var.description
  deployment_id = aws_apigatewayv2_deployment.websocket_deployment.id
  lifecycle {
    create_before_destroy = true
  }
}