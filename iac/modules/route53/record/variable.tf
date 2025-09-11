variable "route53_zone_id" {
  description = "Route53 Zone ID"
  type = string
}

variable "type" {
  description = "レコードタイプ"
  type = string
  default = null
}

variable "name" {
  description = "レコード名"
  type = string
}

variable "ttl" {
  description = "TTL"
  type = number
  default = null
}

variable "records" {
  description = "レコード値"
  type = list(string)
  default = null
}

variable "alias" {
  description = "エイリアス"
  type = object({
    name = string
    zone_id = string
    evaluate_target_health = bool
  }) 
  default = null
}