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
  }

    # 国ごとのルール
    rule {
        name     = "${var.name}-rule-geo_match_statement"
        priority = var.priority

        statement {
            geo_match_statement {
                country_codes = var.country_codes
            }
        }

        visibility_config {
            cloudwatch_metrics_enabled = true
            metric_name                = "BlockNonJP"
            sampled_requests_enabled   = true
        }
    }

    visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "${var.name}-acl-metric"
        sampled_requests_enabled   = true
    }
}
