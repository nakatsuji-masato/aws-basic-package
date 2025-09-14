variable "prefix" {
  type = string
}

variable "environment" {
  type = string
}

variable "api_name" {
    description = "API名"
    type = string
}

variable "description" {
    description = "API説明"
    type = string
    default = ""
}

variable "domain" {
  description = "ドメイン"
  type = string
  default = null
}

variable "acm_arn" {
  description = "ACM ARN"
  type = string
  default = null
}

variable "stage" {
  description = "ステージ"
  type = string
  default = null
}

variable "custom_domain" {
  type    = any
  default = null
}
