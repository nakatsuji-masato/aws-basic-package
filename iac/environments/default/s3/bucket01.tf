# ==========================================================
# (S3) Bucket01
# ==========================================================
/*
module "Bucket01" {
    source      = "../../../modules/s3"
    prefix      = var.prefix
    environment = var.environment
  
    # バケット名
    bucket_name = "bucket01"

    # リージョン
    region = var.region
}
*/