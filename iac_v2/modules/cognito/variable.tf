/**
<Default Cognito>

module "api-authorization" {
    source                  = "../modules/cognito"
    prefix                  = local.prefix
    environment             = local.environment
    name                    = "api-auth-test"
}

<MFA Authorization Case>

module "api-authorization" {
    source                  = "../modules/cognito"
    prefix                  = local.prefix
    environment             = local.environment
    name                    = "api-auth-test"
    mfa_configuration       = "OPTIONAL"
    mfa_sms                 = true      // optional
    mfa_totp                = true      // optional
}
*/

variable "prefix" {
  type = string
}

variable "environment" {
  type = string
}

variable "region" {
  type = string
}

variable "name" {
  description = "Cognito名"
  type        = string
}

variable "mfa_configuration" {
  description = "MFA設定(OFF, ON, OPTIONAL)"
  type        = string
  default     = "OFF"  
}

variable "mfa_sms" {
  description = "MFA SMS設定"
  type        = bool
  default     = false
}

variable "mfa_totp" {
  description = "MFA TOTP設定"
  type        = bool
  default     = false
}

variable "verification_message_template_email_option" {
  description = "検証メッセージ 検証方法"
  type        = string
  default     = "CONFIRM_WITH_CODE"
}

variable "verification_message_template_email_message" {
  description = "検証メッセージ本文"
  type = string
  default = "あなたの検証コードは {####} です。"
}

variable "verification_message_template_email_subject" {
  description = "検証メッセージ件名"
  type = string
  default = "あなたの検証コード"
}

variable "verification_message_template_sms_message" {
  description = "検証メッセージSMS本文"
  type = string
  default = "あなたの検証コードは {####} です。"
}

variable "invite_message_template_email_message" {
  description = "招待メッセージ本文"
  type = string
  default = "ユーザー名は {username}、一時パスワードは {####} です。"
}

variable "invite_message_template_email_subject" {
  description = "招待メッセージ件名"
  type = string
  default = "仮パスワード"
}

variable "invite_message_template_sms_message" {
  description = "招待メッセージSMS本文"
  type = string
  default = "ユーザー名は {username}、一時パスワードは {####} です。"
}

variable "access_token_validity" {
  description = "アクセストークン有効期限(時間)"
  type = number
  default = 1
}

variable "id_token_validity" {
  description = "IDトークン有効期限(時間)"
  type = number
  default = 1
}

variable "refresh_token_validity" {
  description = "リフレッシュトークン有効期限(日)"
  type = number
  default = 1
}

variable "allowed_oauth_flows" {
  type        = list(string)
  default     = []
}

variable "allowed_oauth_flows_user_pool_client" {
  type        = bool
  default     = false
}

variable "allowed_oauth_scopes" {
  type        = list(string)
  default     = []
}

variable "callback_urls" {
  description = "ログイン後リダイレクトURL"
  type        = list(string)
  default     = []
}

variable "logout_urls" {
  description = "ログアウト後リダイレクトURL"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "割り当てるタグ情報"
  type        = map(string)
  default     = {}
}

variable "pre_sign_up" {
  description = "ログイン実行前Lambda"
  default = null
}

variable "post_authentication" {
  description = "ログイン成功後実行Lambda"
  default = null
}

variable "access_s3" {
  description = "アクセス可能S3バケット"
  default = null
}