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

variable "records" {
    type = list(object({
        type = string
        name = string
        ttl  = number
        records = list(string)
    }))
    default = []
}