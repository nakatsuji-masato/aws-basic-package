variable "api_id" {
  type = string
}

variable "api_root_resource_id" {
    type = string
}

variable "api_execution_arn" {
    type = string
}

variable "root" {
    description = "エンドポイントのルートパス"
    type = string
}

variable "method" {
    type = string
}

variable "lambda_arn" {
    type = string
}

variable "lambda_name" {
    type = string
}

variable "authorization" {
    type = string
    default = "NONE"
}

variable "cors" {
    type = bool
    default = false
}