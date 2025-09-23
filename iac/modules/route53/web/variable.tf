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

variable "functions" {
  description = "CloudFront Function定義"
  type = list(object({
    event_type  = string
    name        = string
    comment     = optional(string)
    code        = string
  }))
  default = []
}

variable "geo_restriction" {
  description = "地域制限設定 (拒否する国を指定の場合 restriction_type = blacklist, 許可する国を指定の場合 restriction_type = whitelist)"
  type = object({
    restriction_type = string
    locations = optional(list(string))
  })
  default = {
    restriction_type = "none"  
  }
}