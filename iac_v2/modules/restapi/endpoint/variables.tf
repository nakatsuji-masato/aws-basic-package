variable "api" {
    description = "API情報"
    type = object({
        id                  = string
        root_resource_id    = string
        arn                 = string
    })
}
variable "region" {
    description = "Resion"
    type = string
}

variable "account_id" {
    description = "account_id"
    type = string
}

variable "root" {
    description = "エンドポイントのルートパス"
    type = string
}

variable "method" {
    description = "リクエストメソッド"
    type = string
    default = "GET"
}

variable "lambda" {
    description = "Lambda関数情報"
    type = object({
        arn  = string
        name = string
    })
}

variable "authorization" {
    description = "認証設定"
    type = string
    default = "NONE"
}

variable "authorizer_id" {
    description = "Authorizer ID"
    type = string
    default = null
}

variable "cors" {
    description = "CORS設定"
    type = bool
    default = false
}