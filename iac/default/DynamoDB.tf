# ==========================================================
# DynamoDB
# ==========================================================

/*
module "DDB_Table01" {
    source = "../modules/dynamodb"
    prefix      = local.prefix
    environment = local.environment
    table_name    = "table01"
    attributes    = [
        {
            name = "id"
            type = "S"
        }
    ]
}
*/