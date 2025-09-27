output "lambda" {
    value = var.lambda
}
output "integration" {
    value = aws_api_gateway_integration.lambda_integration
}