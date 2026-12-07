locals {
  name = "${var.prefix}-${var.api_name}"
}

# WebSocket API の設定
resource "aws_apigatewayv2_api" "websocket_api" {
  name                        = local.name
  protocol_type               = "WEBSOCKET"
  region                      = var.region
  route_selection_expression  = var.route_selection_expression
}