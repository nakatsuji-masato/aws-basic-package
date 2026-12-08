# 対象Route53ゾーンの取得
data "aws_route53_zone" "r53zone" {
  name         = var.domain
  private_zone = false
}

# SESドメインの検証
resource "aws_ses_domain_identity" "ses" {
  domain = var.domain
  region = var.region
}

# DNS検証用のTXTレコードをRoute53に追加
resource "aws_route53_record" "ses_verification" {
  zone_id = data.aws_route53_zone.r53zone.zone_id
  name    = "_amazonses.${var.domain}"
  type    = "TXT"
  ttl     = var.ttl
  records = [ aws_ses_domain_identity.ses.verification_token ]
  depends_on = [ data.aws_route53_zone.r53zone ]
}

# DKIM署名用の設定
resource "aws_ses_domain_dkim" "dkim" {
  domain = aws_ses_domain_identity.ses.domain
  region = var.region
}

# DKIMレコード（CNAME）をRoute53に追加
resource "aws_route53_record" "dkim" {
  count   = 3
  zone_id = data.aws_route53_zone.r53zone.zone_id
  name    = "${aws_ses_domain_dkim.dkim.dkim_tokens[count.index]}._domainkey.${var.domain}"
  type    = "CNAME"
  ttl     = var.ttl
  records = ["${aws_ses_domain_dkim.dkim.dkim_tokens[count.index]}.dkim.amazonses.com"]
  depends_on = [ data.aws_route53_zone.r53zone ]
}