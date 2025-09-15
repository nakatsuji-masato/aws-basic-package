variable "domain" {
  description = "ドメイン"
  type = string
}

variable "enable" {
  description = "有効/無効"
  type = bool
  default = true
}

variable "acm_arn" {
  description = "ACM ARN"
  type = string
}

variable "domain_name" {
    type = string
}

variable "origin_id" {
    type = string
}

variable "viewer_protocol_policy" {
    type = string
    default = "redirect-to-https"
}

variable "allowed_methods" {
    type = list(string)
    default = [ "GET", "HEAD" ]
}

variable "cached_methods" {
    type = list(string)
    default = [ "GET", "HEAD" ]
}

variable "s3_bucket_id" {
    type = string
    default = null
}

variable "s3_bucket_arn" {
    type = string
    default = null
}

variable "default_root_object" {
    type = string
    default = "index.html"
}

variable "create_s3_policy" {
  description = "S3バケットポリシーを作成するかどうか"
  type        = bool
  default     = false
}

variable "logging" {
  description = "ログ出力設定"
  type = object({
    include_cookies = bool
    prefix          = string
  })
  default = null
}