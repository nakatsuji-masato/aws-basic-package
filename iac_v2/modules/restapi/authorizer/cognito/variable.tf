variable "name" {
    description = "オーソライザー名"
    type = string
}

variable "region" {
    description = "Region"
    type = string
}

variable "api_id" {
    description = "API ID"
    type = string
}

variable "cognito" {
    description = "認証用Cognito"
    type = object({
      user_pool_id = string
      user_pool_arn = string
    })
}

variable "authorizer_result_ttl_in_seconds" {
  type = number
  default = 300
}

variable "identity_source" {
    description = "Identity Source"
    type = string
    default = "method.request.header.Authorization"
}