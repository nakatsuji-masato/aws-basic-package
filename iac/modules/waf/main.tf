# (ip_set_reference_statementがある場合) IPセットの設定
resource "aws_wafv2_ip_set" "bad_ips" {
    count =             anytrue([for r in var.rule : r.ip_set_reference_statement != null]) ? 1 : 0
    name                = "${var.name}-bad-ip-set"
    scope               = var.scope
    description         = "'${var.name}' Known bad IPs"
    ip_address_version  = one([for r in var.rule : r.ip_set_reference_statement.ip_address_version if r.ip_set_reference_statement != null]...)
    addresses           = one([for r in var.rule : r.ip_set_reference_statement.addresses if r.ip_set_reference_statement != null]...)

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
    }

    # AWS WAF マネージドルールを使用
    dynamic rule {
        for_each = { for r in var.rule : r.name => r }
        iterator = rule_item # 'each' の代わりに 'rule_item' を使う
        content {
            name     = rule_item.value.name
            priority = rule_item.value.priority

            action {
                dynamic allow {
                    for_each = rule_item.value.action == "allow" ? [1] : []
                    content {}
                }
                dynamic block {
                    for_each = rule_item.value.action == "block" ? [1] : []
                    content {}
                }
                dynamic count {
                    for_each = rule_item.value.action == "count" ? [1] : []
                    content {}
                }
            }

            visibility_config {
                cloudwatch_metrics_enabled = true
                metric_name                = "${var.name}-rule-${rule_item.value.name}"
                sampled_requests_enabled   = true
            }

            statement {
                dynamic managed_rule_group_statement {
                    for_each = rule_item.value.managed_rule_group_statement != null ? [rule_item.value.managed_rule_group_statement] : []
                    iterator = mg_stmt
                    content {
                        name        = mg_stmt.value.name
                        version     = mg_stmt.value.version
                        vendor_name = mg_stmt.value.vendor_name
                        dynamic rule_action_override {
                            for_each = mg_stmt.value.rule_action_override != null ? [mg_stmt.value.rule_action_override] : []
                            iterator = override
                            content {
                                name = override.value.name
                                action_to_use {
                                    dynamic allow {
                                        for_each = override.value.action == "allow" ? [1] : []
                                        content {}
                                    }
                                    dynamic block {
                                        for_each = override.value.action == "block" ? [1] : []
                                        content {}
                                    }
                                    dynamic count {
                                        for_each = override.value.action == "count" ? [1] : []
                                        content {}
                                    }
                                }
                            }
                        }
                    }
                }

                # カスタムルール設定
                dynamic rule_group_reference_statement {
                    for_each = rule_item.value.rule_group_reference_statement != null ? [rule_item.value.rule_group_reference_statement] : []
                    content {
                        arn = rule_item.value.arn
                    }
                }

                # IPアドレスルール設定
                dynamic ip_set_reference_statement {
                    for_each = rule_item.value.ip_set_reference_statement != null ? [rule_item.value.ip_set_reference_statement] : []
                    content {
                        arn = aws_wafv2_ip_set.bad_ips[0].arn
                    }
                }

                # 国別ルール設定
                dynamic geo_match_statement {
                    for_each = rule_item.value.geo_match_statement != null ? [rule_item.value.geo_match_statement] : []
                    content {
                        country_codes = rule_item.value.geo_match_statement.country_codes
                    }
                }

                # UserAgentルール設定
                dynamic byte_match_statement {
                    for_each = rule_item.value.byte_match_statement != null ? [rule_item.value.byte_match_statement] : []
                    content {
                        search_string = rule_item.value.search_string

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

                # 他下記statementは未対応なので必要があれば随時入れる
                # - regex_match_statement (正規表現で一致)
                # - regex_pattern_set_reference_statement (事前定義したRegex Pattern Setを参照)
                # - size_constraint_statement (リクエストボディやヘッダサイズで判定)
                # - rate_based_statement (一定時間あたりのリクエスト数で制御)
                # - label_match_statement (他ルールが付与したラベルで判定)
                # - not_statement / and_statement / or_statement (論理演算子で複数条件を組み合わせ)
            }
        }
    }

    visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "${var.name}-acl-metric"
        sampled_requests_enabled   = true
    }
}
