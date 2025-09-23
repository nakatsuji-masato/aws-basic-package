
# AWSアカウント情報の取得
data "aws_caller_identity" "current" {}

# Origin Access Control
resource "aws_cloudfront_origin_access_control" "oac" {
    name                              = "${var.origin_id}-oac" # 環境名などを加えて一意にする
    description                       = "OAC for ${var.origin_id}"
    origin_access_control_origin_type = "s3"
    signing_behavior                  = "always"
    signing_protocol                  = "sigv4"
}

# ログ用S3バケットの設定
resource "aws_s3_bucket" "cloudfront_logs" {
  count  = var.logging != null ? 1 : 0
  bucket = "${var.domain}-logs-bucket"

  tags = {
    Name        = "cloudfront-logs"
    Environment = "prod"
  }
}

# ログ用S3バケットの所有権設定
resource "aws_s3_bucket_ownership_controls" "cloudfront_logs_ownership" {
  count  = var.logging != null ? 1 : 0
  bucket = aws_s3_bucket.cloudfront_logs[count.index].id

  rule {
    # CloudFrontがログを書き込めるように、ACLを有効化します
    object_ownership = "BucketOwnerPreferred"
  }
}

# ログ用S3バケットのポリシー設定
# 自分のアカウントからのみしか書き込みできない仕様
resource "aws_s3_bucket_policy" "cloudfront_logs_policy" {
  count  = var.logging != null ? 1 : 0
  bucket = aws_s3_bucket.cloudfront_logs[count.index].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AWSCloudFrontLogsPolicy"
        Effect    = "Allow"
        Principal = {
          Service = "cloudfront.amazonaws.com"
        }
        Action    = "s3:PutObject"
        Resource  = [ "${aws_s3_bucket.cloudfront_logs[count.index].arn}/*" ]
        Condition = {
          StringEquals = {
            # CloudFrontログを書き込むS3バケットに制限を設けるための設定
            "AWS:SourceAccount" = "${data.aws_caller_identity.current.account_id}"
          }
        }
      }
    ]
  })

  depends_on = [
    aws_s3_bucket_ownership_controls.cloudfront_logs_ownership
  ]
}

# リクエスト時function設定
resource "aws_cloudfront_function" "functions" {
  count   = length(var.functions)
  name    = var.functions[count.index].name
  runtime = "cloudfront-js-1.0"
  comment = var.functions[count.index].comment != null ? var.functions[count.index].comment : null
  publish = true
  code = var.functions[count.index].code
}

resource "aws_cloudfront_distribution" "cdn" {

    enabled = var.enable

    # デフォルトのページ
    default_root_object = var.default_root_object

    # デフォルトのキャッシュ動作定義
    default_cache_behavior {
        target_origin_id       = var.origin_id

        # functions設定 (リクエスト時)
        dynamic function_association {
          for_each = { for idx, func in var.functions : idx => func }
          iterator = func
          content {
            event_type   = func.value.event_type
            function_arn = aws_cloudfront_function.functions[func.key].arn
          }
        }

        viewer_protocol_policy = var.viewer_protocol_policy
        allowed_methods        = var.allowed_methods
        cached_methods         = var.cached_methods

        forwarded_values {
            query_string = false
            cookies {
                forward = "none"
            }
        }
    }

    // 配信元情報
    origin {
        domain_name = var.domain_name
        origin_id   = var.origin_id
        origin_access_control_id = aws_cloudfront_origin_access_control.oac.id
    }

    # エラーページ設定
    custom_error_response {
      error_code = 404
      response_code = 200
      response_page_path = "/error.html"
      error_caching_min_ttl = 0
    }

    # エラーページ設定
    custom_error_response {
      error_code = 403
      response_code = 200
      response_page_path = "/error.html"
      error_caching_min_ttl = 0
    }

    # ...他の設定...
    viewer_certificate {
        acm_certificate_arn = var.acm_arn
        ssl_support_method  = "sni-only"
    }

    # ドメイン名指定
    aliases = [var.domain]

    # ログ出力の設定
    dynamic "logging_config" {
      for_each = var.logging != null ? [var.logging] : []
      content {
        include_cookies = logging_config.value.include_cookies
        bucket          = aws_s3_bucket.cloudfront_logs[0].bucket_domain_name
        prefix          = logging_config.value.prefix
      }
    }

    # 国別許可/拒否
    restrictions {
        geo_restriction {
            restriction_type = var.geo_restriction.restriction_type
            locations = var.geo_restriction.locations != null ? var.geo_restriction.locations : null
        }
    }

    lifecycle {
        create_before_destroy = true
    }
}


# CloudFront OACからのアクセスを許可するバケットポリシー
# cloudfront_distribution_arn が指定された場合にのみ適用
resource "aws_s3_bucket_policy" "cloudfront_oac_policy" {
  count  = var.create_s3_policy ? 1 : 0
  bucket = var.s3_bucket_id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowCloudFrontServicePrincipal"
        Effect    = "Allow"
        Principal = { Service = "cloudfront.amazonaws.com" }
        Action    = "s3:GetObject"
        Resource  = [ "${var.s3_bucket_arn}/*" ]
        Condition = {
          StringEquals = {
            "AWS:SourceArn" = aws_cloudfront_distribution.cdn.arn
          }
        }
      }
    ]
  })
}