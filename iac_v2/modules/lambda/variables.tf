/**
<Default Lambda>

module "Lambda" {
    source                  = "../modules/lambda"
    prefix                  = local.prefix
    filePath                = local.lambda_filePath // <= lambda File Path
    function_name           = "test1"
    region                  = local.region
    // optional
    description             = "test1 description text...."
    // optional
    memorySize              = 256
    // optional
    policyStatements        = [
      {
        "Effect": "Allow"
        "Action": [ "ses:SendEmail" ]
        "Resource": "*"
      }
    ]
}
*/

variable "prefix" {
  description = "Prefix"
  type = string
}

variable "policyStatements" {
  description = "IAMポリシー設定(オプション)"
  type = list(object({
    Effect = string
    Action = list(string)
    Resource = string
  }))
  default = null
}

variable "function_name" {
    description = "関数名"
    type = string
}

variable "region" {
  description = "Region"
  type = string
}

variable "handler" {
    description = "Handler (デフォルトはindex.handle)"
    type = string
    default = "index.handle"
}

variable "description" {
  description = "Lambda関数の説明"
  type = string
  default = ""
}

variable "memorySize" {
  description = "メモリ容量"
  type = number
  default = 128
}

variable "runtime" {
  description = "ランダイム (デフォルトはnodejs22.x)"
  type = string
  default = "nodejs22.x"
}

variable "filePath" {
  description = "関数Zipファイルパス"
  type = string
}

variable "timeout" {
  description = "タイムアウト秒数"
  type = number
  default = 3
}

variable "environment_variables" {
  description = "Lambda環境変数"
  type    = map(string)
  default = {}
}

variable "vpc_subnet_ids" {
  description = "VPCサブネットIDリスト"
  type = list(string)
  default = null
}

variable "vpc_security_group_ids" {
  description = "VPCセキュリティグループIDリスト"
  type = list(string)
  default = null
}