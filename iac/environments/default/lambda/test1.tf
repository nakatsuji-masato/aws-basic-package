# ==========================================================
# (Lambda) test1
# ==========================================================

module "lambda_Test1" {
    source                  = "../../../modules/lambda"
    prefix                  = var.prefix
    environment             = var.environment
    filePath                = local.filePath

    # 関数名
    function_name           = "test1"
    
    # 概要
    description             = "2025.08.06 test1 description"

    # IAMポリシーオプション
    policyStatements        = [
        {
            Effect = "Allow"
            Action = [
                "dynamodb:GetItem",
                "dynamodb:PutItem",
                "dynamodb:UpdateItem",
                "dynamodb:DeleteItem",
                "dynamodb:Query",
                "dynamodb:Scan"
            ]
            Resource = "*"
        }
    ]
}

output "lambda_Test1" {
    value = module.lambda_Test1
}