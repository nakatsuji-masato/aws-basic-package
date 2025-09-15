variable "route53_zone_id" {
    description = "Route53 Zone ID"
    type = string
}

variable "name" {
    description = "レコード名"
    type = string
}

variable "validation_method" {
  description = "検証方法 (DNS, EMAIL)"
  type = string
  default = "DNS"
}

variable "stage" {
  description = "APIステージ"
  type = string
}

variable "api" {
  description = "API"
}