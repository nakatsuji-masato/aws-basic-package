variable "api_id" {
    type = string
}

variable "domain" {
    type = string
}

variable "certificate_arn" {
    description = "ACM証明書認証ARN"
    type = string
}

variable "stage" {
    description = "ステージ名"    
    type = string
}
