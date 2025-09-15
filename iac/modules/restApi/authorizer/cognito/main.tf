data "aws_region" "current" {}

locals {
  authorizer_url = "arn:aws:apigateway:${data.aws_region.current.region}:cognito-idp:path/userpools/${var.cognito.user_pool_id}"
}

# Cognitoオーソライザー作成
resource "aws_api_gateway_authorizer" "cognito_authorizer" {
  name                              = var.name
  rest_api_id                       = var.api_id
  authorizer_uri                    = local.authorizer_url
  identity_source                   = var.identity_source
  authorizer_result_ttl_in_seconds  = var.authorizer_result_ttl_in_seconds
  type                              = "COGNITO_USER_POOLS"
  provider_arns                     = [ var.cognito.user_pool_arn ]
  depends_on                        = [ var.cognito ]
}