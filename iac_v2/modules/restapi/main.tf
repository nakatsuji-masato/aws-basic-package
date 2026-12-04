locals {
  name = "${var.prefix}-${var.api_name}"
}

# REST API
resource "aws_api_gateway_rest_api" "api" {
  name        = local.name
  description = var.description
  region      = var.region
}