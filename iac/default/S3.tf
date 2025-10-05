# ==========================================================
# S3 bucket
# ==========================================================

/*
module "S3_Web" {
    source      = "../modules/s3"
    bucket_name = "nktj2025.xyz"
    region      = local.region
    # 静的ウェブサイトホスティングを有効化
    public      = true
}
*/

module "S3_Test" {
    source                  = "../modules/s3"
    bucket_name             = "xxxxx-storage-test"
    region                  = local.region
    public_access_allow     = true
    cors                    = true
}
