module "S3Web" {
    source      = "../../modules/s3"
  
    # バケット名
    bucket_name = "nktj2025.xyz"

    # リージョン
    region = var.region

    # 静的ウェブサイトホスティングを有効化
    public = true
}

output "S3Web" {
    value = {
        bucket_id = module.S3Web.bucket_id
        arn = module.S3Web.arn
        website_domain = module.S3Web.website_domain
        hosted_zone_id = module.S3Web.hosted_zone_id
    }
}
