resource "aws_api_gateway_domain_name" "api" {
  domain_name = var.domain

  regional_certificate_arn = var.certificate_arn

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  security_policy = "TLS_1_2"
}

resource "aws_api_gateway_base_path_mapping" "api" {
  api_id      = var.api_id
  domain_name = aws_api_gateway_domain_name.api.domain_name
  stage_name  = var.stage
}
