locals {
    name = "${var.prefix}_${var.environment}_${var.table_name}"
}

resource "aws_dynamodb_table" "dynamodb_table" {
    name            = local.name
    billing_mode    = var.billing_mode
    hash_key        = var.hash_key
    range_key       = var.range_key != null ? var.range_key : null

    dynamic "attribute" {
        for_each = var.attributes
        content {
            name = attribute.value.name
            type = attribute.value.type
        }
    }

    tags = var.tags
}