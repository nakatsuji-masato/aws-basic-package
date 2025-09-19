variable "name" {
  description = "WAF名"
  type = string
}

variable "description" {
  description = "概要"
  type = string
  default = null
}

variable "default_action" {
  description = "Default Action"
  type = string
  default = "allow"
}

variable "scope" {
  description = "scope"
  type = string
  default = "REGIONAL"
}

variable "priority" {
    description = "優先度"
    type = number
}

variable "managed_name" {
    description = "WAFマネージドルール名"
    type = string
}

variable "version" {
    description = "WAFマネージドルールバージョン"
    type = string
    default = null
}

variable "vendor_name" {
    description = "Vender Name"
    type = string
}

variable "rule_action_override" {
    description = "ルール別アクション"
    type = optional(list(object({
      name = string
      action = string
    })))
}
