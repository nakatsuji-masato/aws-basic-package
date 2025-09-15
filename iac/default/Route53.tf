# Route53ゾーン設定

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