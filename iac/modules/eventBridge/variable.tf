variable "name" {
  description = "ルール名"
  type = string
}
variable "state" {
  description = "有効/無効 (ENABLED/DISABLED)"
  type = string
  default = "ENABLED"
}

variable "description" {
  description = "ルール説明"
  type = string
  default = null
}

variable "schedule_expression" {
  description = "Cron定期実行ルール"
  type = string
}

variable "target" {
  description = "ターゲット (lambda, sns)"
  type = string
}

variable "target_arn" {
  description = "SNS用ターゲットARN"
  type = string
}

variable "lambda_name" {
  description = "Lambda関数名"
  type = string
  default = null
}

variable "sns_message" {
  description = "SNSメッセージ"
  type = string
  default = "EventBridgeからの通知メッセージです"
}
