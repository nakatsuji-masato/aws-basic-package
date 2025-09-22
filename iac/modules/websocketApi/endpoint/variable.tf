variable "api_id" {
    description = "WebSocketAPI ID"
    type = string
}

variable "lamnbda" {
    description = "Lmanbda関数"
    type = any
}

variable "route_key" {
    description = "ルートキー($connect, $disconnect...)"
    type = string
}