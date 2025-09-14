# ---------------------------------------
# environment - pig (development type)
# ---------------------------------------

# ステートファイルの共有化
terraform {
  backend "s3" {
    bucket  = "nktj2025test-terraform-state"
    key     = "dev/terraform.tfstate"
    region  = "ap-northeast-1"
    profile = "nktj"
  }
}

module "main" {
    source = "../../default"
    environment = "dev"
}