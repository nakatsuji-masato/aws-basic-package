module "Event01" {
    source = "../modules/eventBridge"
    name = "cron_test"
    lambda_arn = module.Lambda.Test1.arn
    lambda_function_name = module.Lambda.Test1.name
    schedule_expression = "cron(0 1 * * ? *)"
}