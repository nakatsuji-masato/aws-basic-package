locals {
  name = "${var.prefix}-${var.environment}-${var.api_name}"
}

# WebSocket API の設定
resource "aws_api_gatewayv2_api" "websocket_api" {
  name          =  local.name
  protocol_type = "WEBSOCKET"
  route_selection_expression = var.route_selection_expression
}