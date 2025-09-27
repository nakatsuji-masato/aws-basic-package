# 現在のAWSリージョンを取得
data "aws_region" "current" {}

# AWSアカウントIDを取得
data "aws_caller_identity" "current" {}

# WebSocket APIのインテグレーションの作成（Lambdaなどとの接続）
resource "aws_apigatewayv2_integration" "websocket_integration" {
    api_id                  = var.api_id
    integration_type        = "AWS_PROXY"
    integration_uri         = "arn:aws:apigateway:${data.aws_region.current.region}:lambda:path/2015-03-31/functions/${var.lambda.arn}/invocations"
}

# WebSocket APIのルート設定（$connect, $disconnectなど）
resource "aws_apigatewayv2_route" "endpoint" {
    api_id     = var.api_id
    route_key  = var.route_key
    target     = "integrations/${aws_apigatewayv2_integration.websocket_integration.id}"
}

# Lambda 呼び出し許可
resource "aws_lambda_permission" "allow_apigw_websocket" {
  statement_id  = "AllowExecutionFromAPIGateway"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda.name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "arn:aws:execute-api:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:${var.api_id}/*/${var.route_key}"
}
