variable "name" {
  description = "ルール名"
  type = string
}

variable "description" {
  description = "ルール説明"
  type = string
  default = null
}

variable "schedule_expression_timezone" {
  description = "定期実行タイムゾーン"
  type = string
  default = "Asia/Tokyo"
}

variable "schedule_expression" {
  description = "Cron定期実行ルール"
  type = string
}

variable "lambda_arn" {
  description = "Lambda関数ARN"
  type = string
}

variable "lambda_function_name" {
  description = "Lambda関数名"
  type = string
}