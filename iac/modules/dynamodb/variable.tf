variable "prefix" {
    type = string
}

variable "environment" {
    type = string
}

variable "table_name" {
    type = string
}

variable "billing_mode" {
    type = string
    default = "PAY_PER_REQUEST"
}

variable "hash_key" {
    type = string
    default = "id"
}

variable "range_key" {
    type = string
    default = null
}

variable "attributes" {
    type = list(object({
        name = string
        type = string
    }))
}

variable "tags" {
    type        = map(string)
    default     = {}
}