locals {
    lambda_list = {
        Test1 = {
            name = "test1",
            policyStatements  = [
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
        },
        Test2 = {
            name = "test2"
            description = "test2 Lambda Function"
            memorySize  = 1024
        }, 
        Test3 ={
            name = "test3"
            description = "2025.08.06 test3 description (CORS TEST)"
        }
    }
}

module "Lambda" {
    for_each                = local.lambda_list
    source                  = "../modules/lambda"
    prefix                  = local.prefix
    environment             = local.environment
    filePath                = local.lambda_filePath
    function_name           = each.value.name
    description             = lookup(each.value, "description", null)
    memorySize              = lookup(each.value, "memorySize", null)
    policyStatements        = lookup(each.value, "policyStatements", null)
}