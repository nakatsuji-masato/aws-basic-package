# SecretManagerの設定
resource "aws_secretsmanager_secret" "secrete_manager" {
  name        = var.name
  description = var.description
  tags = {
    Environment = var.tag_environment
    ManagedBy   = var.tag_managedby
  }
}

# 値の定義
resource "aws_secretsmanager_secret_version" "secret_manager_values" {
    secret_id       = aws_secretsmanager_secret.secrete_manager.id
    secret_string   = jsonencode(var.values)
    
    # 値の変更をTerraformで無視する
    lifecycle {
        ignore_changes = [ secret_string ]
    }
}

output "values" {
    value = var.values
}