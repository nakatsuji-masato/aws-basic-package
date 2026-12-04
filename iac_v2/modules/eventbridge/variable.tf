/**
<Event ON Lambda Function>

module "event" {
  source = "../modules/eventbridge"
  name = "event-01"
  environment = local.environment
  schedule_expression = "cron(0 9 * * ? *)" // 毎日 09:00に実行
  target = "lambda"
  lambda_name = "event-lambda-test"

  // Lambda関数の反映まで待機
  depends_on = [ modules.Lambda ]
}

<Event ON SNS>
module "event" {
  source = "../modules/eventbridge"
  name = "event-02"
  environment = local.environment
  schedule_expression = "cron(0 12 * * ? *)" // 毎日 12:00に実行
  target = "sns"
  target_arn = module.sns.arn
  sns_message = "メッセージを定期的に通知しました"
}
*/

variable "name" {
  description = "ルール名"
  type = string
}

variable "region" {
  description = "Region"
  type = string
}

variable "environment" {
  description = "Environment"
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
  description = "ターゲットARN"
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
  default = "EventBridgeからの通知をしています"
}
