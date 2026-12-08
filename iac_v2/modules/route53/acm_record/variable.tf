variable "zone_id" {
    type = string
}

variable "acm" {
    description = "ACM Certificate"
    type = any
}

variable "ttl" {
    description = "Record TTL"
    type = number
    default = 3600
}