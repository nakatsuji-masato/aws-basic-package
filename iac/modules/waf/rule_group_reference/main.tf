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

    # 自作カスタムルール
    rule {
        name     = "${each.value.name}-rule-rule_group_reference_statement"
        priority = each.value.priority

        statement {
            rule_group_reference_statement {
                arn = var.custom_rule_arn
            }
        }

        visibility_config {
            cloudwatch_metrics_enabled = true
            metric_name                = "CustomRules"
            sampled_requests_enabled   = true
        }
    }

    visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "${var.name}-acl-metric"
        sampled_requests_enabled   = true
    }
}
