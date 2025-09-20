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

variable "rule" {
    description = "ルール"
    type = list(object({
        name        = string
        priority    = number
        action      = string
        managed_rule_group_statement = optional(object({
            name        = string
            version     = optional(string)
            vendor_name = string
            rule_action_override = list(object({
                name    = string
                action  = string
            }))
        }))
        rule_group_reference_statement = optional(object({
          arn = string
        }))
        geo_match_statement = optional(object({
            country_codes = list(string)
        }))
        ip_set_reference_statement = optional(object({
            ip_address_version = optional(string)
            addresses = list(string)
        }))
        byte_match_statement = optional(object({
            search_string = string
            field_to_match = object({
              single_header = object({
                name = string
              })
            })
        }))
    }))
}