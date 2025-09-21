# ==========================================================
# Cognito
# ==========================================================

module "Auth01" {
    source      = "..//modules/cognito"
    prefix      = local.prefix
    environment = local.environment
    name        = "auth01"
}