variable "prefix" {
    type = string
    default = ""
}

variable "environment" {
    type = string
    default = ""
}

variable "region" {
    description = "リージョン"
    type = string
}

variable "bucket_name" {
    description = "S3バケット名"
    type = string
}

variable "public" {
    description = "サイト公開設定"
    type = bool
    default = false
}

variable "tags_environment" {
    description = "S3環境名"
    type        = string
    default     = "dev"
}