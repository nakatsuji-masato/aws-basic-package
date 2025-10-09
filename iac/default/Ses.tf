# ==========================================================
# Amazon SES
# ==========================================================

# 受信可能なメールアドレスをここに指定
# AmazonSESではデフォルトでサンドボックス状態なのでIDでメールアドレス検証で登録されたメールアドレスにしか送信できない
# 本番運用時はAWSプロダクションモード（制限解除）申請が必要

locals {
    ses_email = [
        "nakatsuji.sak19@gmail.com"
    ]
}

# メールアドレス検証の設定
module "SES01_EMAIL" {
    count = length(local.ses_email)
    source = "../modules/ses/email"
    email = local.ses_email[count.index]
}

# ドメイン検証の設定
module "SES_DOMAIN" {
    source = "../modules/ses/domain"
    domain ="nktj2025.xyz"
}