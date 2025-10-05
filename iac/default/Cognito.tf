# ==========================================================
# Cognito
# ==========================================================

module "Auth01" {
    source      = "..//modules/cognito"
    prefix      = local.prefix
    environment = local.environment
    name        = "auth01"
    post_authentication = module.Lambda.cognito_post_authentication
    depends_on = [ module.Lambda.cognito_post_authentication ]
}