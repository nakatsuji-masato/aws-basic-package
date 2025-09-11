variable "domain" {
    description = "ドメイン"
    type        = string
}

variable "tag_environment" {
    description = ""
    type        = string
    default     = "production"
}

variable "tag_ManagedBy" {
    description = ""
    type        = string
    default     = "Terraform"
}