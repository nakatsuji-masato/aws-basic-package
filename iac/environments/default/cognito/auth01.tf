# ==========================================================
# (Cognito) Auth01
# ==========================================================

module "Auth01" {
    source = "../../../modules/cognito"
    prefix      = var.prefix
    environment = var.environment

    # Cognito名
    name        = "auth01"
}