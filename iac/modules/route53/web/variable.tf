variable "route53_zone_id" {
  description = "Route53 Zone ID"
  type = string
}

variable "domain_name" {
  description = "ドメイン名"
  type = string
}

variable "profile" {
  description = "プロファイル"
  type = string
}

variable "enable" {
  description = "有効/無効"
  type = bool
  default = true
}

variable "validation_method" {
  description = "検証方法 (DNS, EMAIL)"
  type = string
  default = "DNS"
}

variable "ttl" {
    description = "TTL"
    type = number
    default = 3600
}