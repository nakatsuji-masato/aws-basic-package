# ==========================================================
# (Lambda) test3
# ==========================================================

module "lambda_Test3" {
    source                  = "../../../modules/lambda"
    prefix                  = var.prefix
    environment             = var.environment
    filePath                = local.filePath

    # 関数名
    function_name           = "test3"

    # 概要
    description             = "2025.08.06 test3 description (CORS TEST)"
}

output "lambda_Test3" {
    value = module.lambda_Test3
}