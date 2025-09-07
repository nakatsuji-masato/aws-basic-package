variable "vpc_name" {
  description = "VPCプロジェクト名"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC の CIDR ブロック"
  type        = string
  default     = "10.0.0.0/16"
}

variable "publics" {
  description = "パブリック情報"
  type = list(object({
    cidr    = string
    availability_zone = string
  }))
  default = []
}

variable "privates" {
  description = "プライベート情報"
  type = list(object({
    cidr    = string
    availability_zone = string
  }))
  default = []
}

/*
variable "public_subnet_cidrs" {
  description = "パブリックサブネットの CIDR ブロックのリスト"
  type        = list(string)
  default     = ["10.0.1.0/24" ]
}

variable "private_subnet_cidrs" {
  description = "プライベートサブネットの CIDR ブロックのリスト"
  type        = list(string)
  default     = ["10.0.101.0/24" ]
}

variable "availability_zones" {
  description = "List of availability zones to use."
  type        = list(string)
  default     = ["ap-northeast-1a", "ap-northeast-1c"]
}
*/