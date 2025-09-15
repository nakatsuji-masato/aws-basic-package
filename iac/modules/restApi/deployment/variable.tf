variable "api" {
    description = "API情報"
    type = object({
      id                = string
      root_resource_id  = string
      arn               = string 
    })
}

variable "stage" {
    description = "ステージ名"
    type = string
}

variable "description" {
    description = "ステージ概要"
    type = string
    default = null
}

variable "lambda"{
    description = "Lambda関数(デプロイメント可否判断)"
}