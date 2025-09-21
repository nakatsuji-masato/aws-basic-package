# ==========================================================
# Route53 (Record)
# ==========================================================

# Route53ゾーンを取得
data "aws_route53_zone" "zone" {
    name = "nktj2025.xyz"
}

# Aレコード api.nktj2025.xyz
module "Route53_Record_API" {
    source              = "../modules/route53/api"
    route53_zone_id     = data.aws_route53_zone.zone.zone_id
    name                = "api.nktj2025.xyz"
    stage               = "dev"
    api                 = module.API01
}

# Aレコード nktj2025.xyz
module "Route53_Record_Web" {
    source              = "../modules/route53/web"
    route53_zone_id     = data.aws_route53_zone.zone.zone_id
    domain_name         = "nktj2025.xyz"
    profile             = local.profile
    enable              = false # 一時的に無効
}

/*
# WAF設定
module "WebACL" {
    source = "../modules/waf"
    name = "web_waf"
    rule = [
        {
            name = "rule1"
            priority = 1
            action = "block"
            geo_match_statement = {
                country_codes = [ "CN" ]
            }
        }
    ]
}
*/