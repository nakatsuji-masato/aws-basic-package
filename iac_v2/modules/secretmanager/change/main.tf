// 既存のSecrets Managerを取得
data "aws_secretsmanager_secret" "sm" {
  name      = var.name
  region    = var.region
}

// 値を更新
resource "aws_secretsmanager_secret_version" "sm" {
  secret_id     = data.aws_secretsmanager_secret.sm.id
  region        = var.region
  secret_string = var.value
  depends_on    = [ data.aws_secretsmanager_secret.sm ]
}