variable "api_id" {
    description = "WebSocketAPI ID"
    type = string
}

variable "region" {
    type = string
}

variable "account_id" {
    description = "account_id"
    type = string
}

variable "lambda" {
    description = "lambda関数"
    type = any
}

variable "route_key" {
    description = "ルートキー($connect, $disconnect...)"
    type = string
}