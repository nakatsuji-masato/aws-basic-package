# WebSocket APIのインテグレーションの作成（Lambdaなどとの接続）
resource "aws_apigatewayv2_integration" "websocket_integration" {
    api_id                  = var.api_id
    region                  = var.region
    integration_type        = "AWS_PROXY"
    integration_uri         = "arn:aws:apigateway:${var.region}:lambda:path/2015-03-31/functions/${var.lambda.arn}/invocations"
}

# WebSocket APIのルート設定（$connect, $disconnectなど）
resource "aws_apigatewayv2_route" "endpoint" {
    api_id      = var.api_id
    region      = var.region
    route_key   = var.route_key
    target      = "integrations/${aws_apigatewayv2_integration.websocket_integration.id}"
}

# Lambda 呼び出し許可
resource "aws_lambda_permission" "allow_apigw_websocket" {
    statement_id  = "AllowExecutionFromAPIGateway"
    region        = var.region
    action        = "lambda:InvokeFunction"
    function_name = var.lambda.name
    principal     = "apigateway.amazonaws.com"
    source_arn    = "arn:aws:execute-api:${var.region}:${var.account_id}:${var.api_id}/*/${var.route_key}"
}
