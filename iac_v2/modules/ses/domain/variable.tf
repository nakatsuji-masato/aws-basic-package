variable "domain" {
  description = "ドメイン"
  type        = string
  default     = "example.com"
}

variable "region" {
  type = string
}

variable "ttl" {
  type = number
  default = 600
}