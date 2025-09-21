# SNSトピックの作成
resource "aws_sns_topic" "topic" {
  name = var.name
}

# SNSトピックへのサブスクリプション
resource "aws_sns_topic_subscription" "email_subscription" {
  for_each = { for f in var.subscriptions : f.protocol => f }
  topic_arn = aws_sns_topic.topic.arn
  protocol  = each.value.protocol
  endpoint  = each.value.endpoint
}

data "aws_caller_identity" "current" {}

# SNS トピックにアクセス制御ポリシー設定 (必要ならば追加)
resource "aws_sns_topic_policy" "sns_policy" {
  arn    = aws_sns_topic.topic.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid = var.name
        Effect = "Allow"
        Principal = {
            AWS: "*"
        }
        Action = [
            "SNS:Publish",
            "SNS:RemovePermission",
            "SNS:SetTopicAttributes",
            "SNS:DeleteTopic",
            "SNS:ListSubscriptionsByTopic",
            "SNS:GetTopicAttributes",
            "SNS:AddPermission",
            "SNS:Subscribe"
        ]
        Resource = aws_sns_topic.topic.arn
        Condition = {
          StringEquals = {
            "AWS:SourceOwner" = data.aws_caller_identity.current.account_id
          }
        }
      }
    ]
  })
}

