variable "api_id" {
    description = "WebSocketAPI ID"
    type = string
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