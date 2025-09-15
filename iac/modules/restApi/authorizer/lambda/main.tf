data "aws_region" "current" {}

locals {
  authorizer_url = "ararn:aws:apigateway:${data.aws_region.current.region}:lambda:path/2015-03-31/functions/${var.lambda.arn}/invocations"
}

# Lambdaオーソライザーの作成
resource "aws_api_gateway_authorizer" "lambda_authorizer" {
  name                              = var.name
  rest_api_id                       = var.api_id
  authorizer_uri                    = local.authorizer_url
  authorizer_result_ttl_in_seconds  = var.authorizer_result_ttl_in_seconds
  type                              = "TOKEN"
  identity_source                   = var.identity_source
  depends_on                        = [ var.lambda ]
}