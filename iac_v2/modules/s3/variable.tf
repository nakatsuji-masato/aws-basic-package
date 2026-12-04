/**
<Default S3 bucket>

module "s3" {
  source = "../modules/s3"
  prefix = local.prefix
  bucket_name = "test-bucket"
  tags_environment = local.environment
}
*/

variable "prefix" {
    type = string
    default = "Prefix"
}

variable "region" {
    default = "Region"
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

variable "public_access_allow" {
    description = "パブリックアクセス許可"
    type        = bool
    default     = false
}

variable "cors" {
    description = "CORS設定"
    type        = bool
    default     = false
}

variable "cors_allow_origins" {
    description = "CORS許可オリジン"
    default = null
}

variable "cors_allow_method" {
    description = "CORS許可メソッド"
    default = null
}