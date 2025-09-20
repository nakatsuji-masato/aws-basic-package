variable "vpc_name" {
  description = "VPC名"
  type        = string
}

variable "enable_dns_support" {
  description = "DNS解決設定"
  type = bool
  default = true
}

variable "enable_dns_hostnames" {
  description = "パブリックDNSDNSホスト名割り当て"
  type = bool
  default = true
}

variable "vpc_cidr" {
  description = "VPCのCIDRブロック"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_publics" {
  description = "サブネット設定(public)"
  type = list(object({
    cidr    = string
    availability_zone = string
  }))
  default = []
}

variable "subnet_privates" {
  description = "サブネット設定(private)"
  type = list(object({
    cidr    = string
    availability_zone = string
  }))
  default = []
}

variable "natGateway" {
  description = "NATゲートウェイ有効/無効"
  type = bool
  default = false
}