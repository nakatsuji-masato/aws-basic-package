/*
<Default Secret Manager>

module "secret-data" {
    source = "../modules/secretmanager"
    prefix = local.prefix
    environment = local.environment
    region = local.region
    name = "secret-data"
    environment = local.environment
    default_values = {
        username = "admin"
        password = 123456
    }
}
*/

variable "name" {
    description = "シークレット名"
    type = string
}

variable "prefix" {
    description = "Prefix"
    type = string
}

variable "region" {
    description = "Region"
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

variable "default_values" {
    description = "初期値"
    type = map(string)
}
