# ==========================================================
# (VPC) vpc_01
# ==========================================================
/*
module "VPC01" {
    source  ="../modules/vpc"
    vpc_name = "vpc_01"
    subnet_publics = [
        {
            cidr = "10.0.1.0/24"
            availability_zone = "ap-northeast-1a"
        }
    ]
    subnet_privates = [
        {
            cidr = "10.0.101.0/24"
            availability_zone = "ap-northeast-1a"
        }
    ]
}*/