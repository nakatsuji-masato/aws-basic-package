# ==========================================================
# (Route53) nktj2025.xyz
# ==========================================================

# Route53ゾーン設定
module "nktj2025xyz" {
    source = "../../modules/route53"
    domain = "nktj2025.xyz"
}

# ※ 上記ゾーンが設定後は
#    ドメイン取得したサービスでのDNS設定でネームサーバーを変更することを忘れずに
#    ネームサーバーはRoute53ゾーンのNSレコード値に4つあるので、それを設定する

# SSL用レコード(CNAME) nktj2025.xyz
module "Record1_SSL" {
    source  = "../../modules/route53/recordOnSsl"
    profile = var.profile
    route53_zone_id = module.nktj2025xyz.zone_id
    name    = "nktj2025.xyz"
}

# ※ 上記でACM証明書を発行後、DNS承認が開始されて承認済みになるまで
#    実際にかなり時間がかかるケース有 (1時間弱)

# CloudFrontディストリビュージョン作成
module "Record1_CloudFront" {
    source = "../../modules/cloudFront"
    domain  = "nktj2025.xyz"
    acm_arn = module.Record1_SSL.acm_arn
    domain_name = "${var.s3_bucket_id}.s3.ap-northeast-1.amazonaws.com"    # S3のリージョナルドメイン名 (リージョンは適宜変更)
    origin_id = "nktj2025.xyz"
    depends_on = [ module.Record1_SSL ]
    s3_bucket_id = var.s3_bucket_id
    s3_bucket_arn = var.s3_bucket_arn
    create_s3_policy = true
    # ログ出力
    logging = {
      include_cookies = true
      prefix = "logs/"
    }
}

# Aレコード nktj2025.xyz
module "Recode1_A" {
    source                      = "../../modules/route53/record"
    route53_zone_id             = module.nktj2025xyz.zone_id
    name                        = "nktj2025.xyz"
    ttl                         = 3600
    alias = {
        # 非SSLの場合は下記に変更
        # name                    = var.alias_name
        # zone_id                 = var.alias_zone
        name                    = module.Record1_CloudFront.domain_name
        zone_id                 = module.Record1_CloudFront.zone_id
        evaluate_target_health  = true
    }
    depends_on = [ module.Record1_CloudFront ]
}

# Aレコード api.nktj2025.xyz
/*
module "Record2_A" {
    source                      = "../../modules/route53/recordApiGateway"
    route53_zone_id             = module.nktj2025xyz.zone_id
    name                        = "api.nktj2025.xyz"
}

output "API_custom_domain" {
    value = module.Record2_A.custom_domain 
}
*/