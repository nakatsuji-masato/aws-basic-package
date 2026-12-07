variable "api_id" {
    description = "WebSocketAPI ID"
    type = string
}

variable "region" {
    type = string
}

variable "name" {
    description = "オーソライザー名"
    type = string
}

variable "lambda" {
    description = "認証用Lambda"
}

variable "identity_source" {
    description = "Identity Source"
    type = string
    default = "request.header.Authorization"
}