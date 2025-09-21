variable "name" {
    description = "シークレット名"
    type = string
}

variable "description" {
    description = "シークレット概要"
    type = string
    default = null
}

variable "tag_environment" {
    type = string
    default = "dev"
}

variable "tag_managedby" {
    type = string
    default = "terraform"
}

variable "values" {
    description = "初期値"
    type = map(string)
}
