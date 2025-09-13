locals {
  name = "${var.prefix}-${var.environment}-${var.api_name}"
}

# REST API
resource "aws_api_gateway_rest_api" "api" {
  name        = local.name
  description = var.description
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