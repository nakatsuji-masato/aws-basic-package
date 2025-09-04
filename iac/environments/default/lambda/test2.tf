# ==========================================================
# (Lambda) test2
# ==========================================================

module "lambda_Test2" {
    source                  = "../../../modules/lambda"
    prefix                  = var.prefix
    environment             = var.environment
    filePath                = local.filePath

    # 関数名
    function_name           = "test2"

    # 概要
    description             = "test2 Lambda Function"

    # 割当メモリー容量
    memorySize              = 1024
}

output "lambda_Test2" {
    value = module.lambda_Test2
}