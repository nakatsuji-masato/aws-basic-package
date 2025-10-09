# ==========================================================
# Lambda
# ==========================================================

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
            /*
            # VPC設定
            vpc_subnet_ids          = [ module.VPC01.private_subnet[0].id ]
            vpc_security_group_ids  = [ module.VPC01.vpc.default_security_group_id ]
            */
        }
        WebSocket_Connect = {
            name = "WebSocket_Connect"
        }
        WebSocket_Disconnect = {
            name = "WebSocket_Disconnect"
        }
        WebSocket_Default = {
            name = "WebSocket_Default"
        }
        cognito_post_authentication = {
            name = "cognito_post_authentication"
        }
        send_mail_test = {
            name = "send_mail_test"      
            policyStatements  = [
                {
                    "Effect": "Allow"
                    "Action": [ "ses:SendEmail" ]
                    "Resource": "*"
                }
            ]      
        }
        send_sns_test = {
            name = "send_sns_test"
            policyStatements = [
                {
                    "Effect": "Allow",
                    "Action": [ "sns:Publish" ],
                    "Resource": "*"
                }
            ]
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
    vpc_security_group_ids  = lookup(each.value, "vpc_security_group_ids", null)
    vpc_subnet_ids          = lookup(each.value, "vpc_subnet_ids", null)
}