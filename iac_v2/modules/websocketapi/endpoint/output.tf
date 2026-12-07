output "endpoint" {
    value = aws_apigatewayv2_route.endpoint
}
output "lambda" {
    value = var.lambda
}
output "integration" {
    value = aws_apigatewayv2_integration.websocket_integration
}