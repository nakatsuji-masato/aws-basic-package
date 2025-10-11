# ==========================================================
# Cognito
# ==========================================================

module "Auth01" {
    source                  = "..//modules/cognito"
    prefix                  = local.prefix
    environment             = local.environment
    name                    = "auth01"
    post_authentication     = module.Lambda.cognito_post_authentication
    access_s3               = module.S3_Test
    depends_on              = [ module.Lambda.cognito_post_authentication ]
    mfa_configuration       = "OPTIONAL"
    mfa_sms                 = true
    mfa_totp                = true
}