resource "aws_api_gatewayv2_authorizer" "websocket_authorizer" {
  api_id            = var.api_id
  region            = var.region
  authorizer_type   = "REQUEST"
  name              = var.name
  authorizer_uri    = var.lambda.invoke_arn
  identity_source   = var.identity_source 
  
  # Lambdaオーソライザーを呼び出すための設定
  authorizer_credentials_arn = aws_iam_role.lambda_execution_role.arn
}