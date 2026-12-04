locals {

  name = "${var.name}-${var.environment}"
}

# EventBridge ルール (Cron)
resource "aws_cloudwatch_event_rule" "cron_rule" {
  name                          = local.name
  region                        = var.region
  state                         = var.state
  schedule_expression           = var.schedule_expression
  description                   = var.description
}

# ② EventBridge のターゲット設定
resource "aws_cloudwatch_event_target" "event_target" {
  rule                = aws_cloudwatch_event_rule.cron_rule.name
  arn                 = var.target_arn
  region              = var.region

  input = var.target == "sns" ? jsonencode({
    message = var.sns_message
  }) : null
}

# ③ Lambda に EventBridge からの呼び出しを許可
resource "aws_lambda_permission" "allow_eventbridge" {
  count               = var.target == "lambda" ? 1 : 0
  region              = var.region
  statement_id        = "AllowExecutionFromEventBridge"
  action              = "lambda:InvokeFunction"
  function_name       = var.lambda_name
  principal           = "events.amazonaws.com"
  source_arn          = aws_cloudwatch_event_rule.cron_rule.arn
}

data "aws_caller_identity" "current" {}

# ③ SNSトピック に EventBridge からの呼び出しを許可
resource "aws_sns_topic_policy" "allow_eventbridge" {
  count               = var.target == "sns" ? 1 : 0
  arn                 = var.target_arn
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [      
      {
        Sid      = "AllowExecutionFromEventBridge"
        Effect    = "Allow"
        Principal = {
          Service = "events.amazonaws.com"
        }
        Action   = "sns:Publish"
        Resource = var.target_arn
      }
    ]
  })
}