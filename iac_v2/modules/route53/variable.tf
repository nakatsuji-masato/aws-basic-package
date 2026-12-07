/**
<Default Route53 (ON ACM Certificate) >

module "route53" {
  source = "../modules/route53"
  domain = "yamada.com"
  environment = local.environment
}

module "route53_acm" {
  source = "../modules/route53/acm"
  domain = "www.yamada.com"
}

module "route53_acm_record" {
  source = "../modules/route53/acm_recode"
  zone_id = module.route53.zone_id
  acm = module.route53_acm 
}

※ API、CloudFrontで上記acmのドメインを使用する場合は、
   route53_acm_recordモジュール内でのACM証明書検証完了後に certificate_arn が渡されるので
   それを各リソースに割り当てる。

   その為、必ずdepends_onで module.route53_acm_record を入れておくこと。
   これがないとACM証明書検証の完了を待たずにリソースが作ろうとしてエラーとなってしまう。  
*/

variable "domain" {
    type = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}