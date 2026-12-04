locals {
  name = "${var.prefix}-${var.name}"
}

# SecretManagerの設定
resource "aws_secretsmanager_secret" "secrete_manager" {
  name        = local.name
  description = var.description
  region      = var.region
  tags = {
    Environment = var.tag_environment
    ManagedBy   = var.tag_managedby
  }
}

# 値の定義
resource "aws_secretsmanager_secret_version" "secret_manager_values" {
    secret_id       = aws_secretsmanager_secret.secrete_manager.id
    secret_string   = jsonencode(var.default_values)
    region          = var.region
    
    # 値の変更をTerraformで無視する
    lifecycle {
        ignore_changes = [ secret_string ]
    }
}

