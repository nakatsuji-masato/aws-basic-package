# (ip_set_reference_statementがある場合) IPセットの設定
resource "aws_wafv2_ip_set" "bad_ips" {
    name                = "${var.name}-bad-ip-set"
    scope               = var.scope
    description         = "'${var.name}' Known bad IPs"
    ip_address_version  = var.ip_address_version
    addresses           = var.addresses

    tags = {
        Environment = "prod"
    }
}

resource "aws_wafv2_web_acl" "webacl" {
  name        = var.name
  description = var.description
  scope       = var.scope 

  default_action {
    dynamic allow {
        for_each = var.default_action == "allow" ? [1] : []
        content {}
    }
    dynamic block {
        for_each = var.default_action == "block" ? [1] : []
        content {}
    }
    dynamic count {
        for_each = var.default_action == "count" ? [1] : []
        content {}
    }
  }

    # 特定IPに対するルール
    rule {
        name     = "${var.name}-rule-ip_set_reference_statement"
        priority = var.priority

        statement {
            ip_set_reference_statement {
                arn = aws_wafv2_ip_set.bad_ips.arn
            }
        }

        visibility_config {
            cloudwatch_metrics_enabled = true
            metric_name                = "BlockBadIPs"
            sampled_requests_enabled   = true
        }
    }

    visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "${var.name}-acl-metric"
        sampled_requests_enabled   = true
    }
}
