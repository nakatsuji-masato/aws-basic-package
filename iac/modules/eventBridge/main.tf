# EventBridge ルール (Cron)
resource "aws_cloudwatch_event_rule" "cron_rule" {
  name                          = var.name
  schedule_expression           = var.schedule_expression
  description                   = var.description
}

# ② EventBridge → Lambda のターゲット
resource "aws_cloudwatch_event_target" "lambda_target" {
  rule                = aws_cloudwatch_event_rule.cron_rule.name
  arn                 = var.lambda_arn
}

# ③ Lambda に EventBridge からの呼び出しを許可
resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id        = "AllowExecutionFromEventBridge"
  action              = "lambda:InvokeFunction"
  function_name       = var.lambda_function_name
  principal           = "events.amazonaws.com"
  source_arn          = aws_cloudwatch_event_rule.cron_rule.arn
}