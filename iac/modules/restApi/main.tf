locals {
  name = "${var.prefix}-${var.environment}-${var.api_name}"
}

# REST API
resource "aws_api_gateway_rest_api" "api" {
  name        = local.name
  description = var.description
}

# (ドメインがある場合) API Gatewayとカスタムドメインを結び付け
resource "aws_api_gateway_base_path_mapping" "mapping" {
  count       = var.domain != null && var.stage != null ? 1 : 0
  api_id      = aws_api_gateway_rest_api.api.id
  stage_name  = var.stage
  domain_name = var.domain
  depends_on = [ var.custom_domain ]
}

output "id" {
  value = aws_api_gateway_rest_api.api.id
}

output "arn" {
  value = aws_api_gateway_rest_api.api.arn
}

output "root_resource_id" {
  value = aws_api_gateway_rest_api.api.root_resource_id
}