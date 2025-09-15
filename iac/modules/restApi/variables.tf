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