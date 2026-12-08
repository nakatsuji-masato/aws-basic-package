variable "domain" {
    type = string
}

variable "method" {
    type = string
    default = "DNS"
}

variable "region" {
    type = string
}

variable "subject_alternative_names" {
    description = "同じ証明書で複数ドメイン指定(任意)"
    type = list(string)
    default = []
}
