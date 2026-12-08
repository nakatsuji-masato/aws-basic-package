# SNSトピックの作成
resource "aws_sns_topic" "topic" {
  name    = var.name
  region  = var.region
}

# SNSトピックへのサブスクリプション
resource "aws_sns_topic_subscription" "email_subscription" {
  for_each  = { for f in var.subscriptions : f.protocol => f }
  region    = var.region
  topic_arn = aws_sns_topic.topic.arn
  protocol  = each.value.protocol
  endpoint  = each.value.endpoint
}