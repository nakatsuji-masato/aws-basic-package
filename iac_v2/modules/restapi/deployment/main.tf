# デプロイメント
resource "aws_api_gateway_deployment" "api_deployment" {
  rest_api_id = var.api.id 
  region      = var.region
  triggers = {
    redeploy = var.trigger_redeploy != null ? var.trigger_redeploy : timestamp()
  }
}

# ステージ作成
resource "aws_api_gateway_stage" "api_stage" {
  stage_name    = var.stage
  region        = var.region
  rest_api_id   = var.api.id
  description   = var.description
  deployment_id = aws_api_gateway_deployment.api_deployment.id
  lifecycle {
    create_before_destroy = true
  }
}