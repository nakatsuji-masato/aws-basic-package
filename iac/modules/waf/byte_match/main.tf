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

    # User-Agentが特定値の時のルール
    rule {
        name     = "${var.name}-rule-byte_match_statement"
        priority = var.priority

        statement {
            byte_match_statement {
                search_string = "BadBot" # 検索する文字列

                field_to_match {
                    single_header {
                        name = "user-agent" # 対象ヘッダー（小文字指定が推奨）
                    }
                }

                positional_constraint = "CONTAINS" # 一致条件 (STARTS_WITH, ENDS_WITH, EXACTLY, CONTAINS)
            
                text_transformation {
                    priority = 0
                    type     = "NONE" # 大文字小文字変換や正規化が不要なら NONE
                }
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
