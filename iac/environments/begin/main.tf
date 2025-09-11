variable "environment" {
    type = string
}

locals {
  region = "ap-northeast-1"
  prefix = "xxxxx"
  profile = "nktj"
}

# provider
provider "aws" {
  profile   = local.profile
  region    = local.region
}

# Route53ゾーン設定
module "nktj2025xyz" {
    source = "../../modules/route53"
    domain = "nktj2025.xyz"
}


