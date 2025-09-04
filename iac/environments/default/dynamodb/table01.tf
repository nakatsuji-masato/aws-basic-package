# ==========================================================
# (RestAPI) API01
# ==========================================================

module "DDB_Table01" {
    source = "../../../modules/dynamodb"
    prefix      = var.prefix
    environment = var.environment

    # テーブル名
    table_name    = "table01"

    attributes    = [
        {
            name = "id"
            type = "S"
        }
    ]
}