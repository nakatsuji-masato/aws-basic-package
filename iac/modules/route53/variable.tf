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
        ttl  = optional(number)
        records = optional(list(string))
        alias = optional(object({
            name = string
            zone_id = string
            evaluate_target_health = bool
        }))
    }))
    default = []
}