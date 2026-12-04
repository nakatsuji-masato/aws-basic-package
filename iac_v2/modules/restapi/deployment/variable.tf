variable "api" {
    description = "API情報"
    type = object({
      id                = string
      root_resource_id  = string
      arn               = string 
    })
}

variable "region" {
    type = string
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

variable "trigger_redeploy"{
    description = "トリガー条件"
    type = string
    default = null
}