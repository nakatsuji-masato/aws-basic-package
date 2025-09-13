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
/*
variable "endpoints" {
  description = "API Endpoints"
    type = list(object({
    root = string
    method = optional(string)
    lambda = object({
      arn = string
      name = string
    })
    cors = optional(bool)
    authorization = optional(string)
  }))
}

variable "stage" {
  description = "API Stage"
  type = string
  default = "dev"
}
*/