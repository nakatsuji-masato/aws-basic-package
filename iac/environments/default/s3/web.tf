module "S3Web" {
    source      = "../../../modules/s3"
    prefix      = var.prefix
    environment = var.environment
  
    # バケット名
    bucket_name = "webs"

    # リージョン
    region = var.region
}

output "S3WebArn" {
    value = module.S3Web.arn
}