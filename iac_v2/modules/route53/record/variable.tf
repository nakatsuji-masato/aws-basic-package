variable "zone_id" {
    type = string
}

variable "record_domain" {
    type = string
}

variable "type" {
    description = "Record Type (A, CNAME, TXT ....)"
    type = string
}

variable "ttl" {
    description = "Record TTL"
    type = number
    default = 3600
}

variable "records" {
    type = list(string)
}