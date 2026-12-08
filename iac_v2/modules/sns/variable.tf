variable "name" {
  description = "SNSトピック名"
  type = string
}

variable "region" {
  type = string
}

variable "subscriptions" {
  description = "SNSトピックへのサブスクリプション"
  type = list(object({
    protocol = string
    endpoint = string
  }))
}