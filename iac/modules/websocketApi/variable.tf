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

variable "route_selection_expression" {
    type = string
    default = "$request.body.action"
}