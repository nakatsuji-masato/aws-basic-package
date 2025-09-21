variable "domain" {
  description = "ドメイン"
  type        = string
  default     = "example.com"
}

variable "ttl" {
  type = number
  default = 600
}