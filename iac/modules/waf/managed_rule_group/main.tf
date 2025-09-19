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

    # AWS WAF マネージドルールを使用
    rule {
        name     = "${var.name}-rule-managed_rule_group_statement"
        priority = var.priority

        statement {
            managed_rule_group_statement {
                name            = var.managed_name
                version         = var.version
                vendor_name     = var.vendor_name
                    dynamic rule_action_override {
                        for_each = var.rule_action_override != null ? [ var.rule_action_override ] : []
                        content {
                            name = each.value.name
                            action_to_use {
                                dynamic allow {
                                    for_each = each.value.action == "allow" ? [1] : []
                                    content {}
                                }
                                dynamic block {
                                    for_each = each.value.action == "block" ? [1] : []
                                    content {}
                                }
                                dynamic count {
                                    for_each = each.value.action == "count" ? [1] : []
                                    content {}
                                }
                            }
                        }
                    }
                }
        }

        visibility_config {
            cloudwatch_metrics_enabled = true
            metric_name                = "ManagedRules"
            sampled_requests_enabled   = true
        }
    }

    visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "${var.name}-acl-metric"
        sampled_requests_enabled   = true
    }
}
