# WebSocket APIのインテグレーションの作成（Lambdaなどとの接続）
resource "aws_api_gatewayv2_integration" "websocket_integration" {
    api_id                  = var.api_id
    integration_type        = "AWS_PROXY"
    integration_uri         = var.lambda.arn
    payload_format_version  = "2.0"
}

# WebSocket APIのルート設定（$connect, $disconnectなど）
resource "aws_api_gatewayv2_route" "endpoint" {
    api_id     = var.api_id
    route_key  = var.route_key
    target     = "integrations/${aws_api_gatewayv2_integration.websocket_integration.id}"
}
