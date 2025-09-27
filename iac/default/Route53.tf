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
    functions = [ 
        {
            event_type = "viewer-request"
            name = "nktj2025xyz_function_wordpress_block"
            description = "WordPressに関連する不正アクセスブロック+ベーシック認証機能追加"
            code = file("${path.module}/functions/cloudfront_viewer_request.js")
        }
    ]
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