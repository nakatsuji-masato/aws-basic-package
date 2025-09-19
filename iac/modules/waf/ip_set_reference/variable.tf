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

variable "ip_address_version" {
  type = string
  default = "IPV4"
}

variable "addresses" {
  type = list(string)
}