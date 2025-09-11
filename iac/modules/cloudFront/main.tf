# Origin Access Control
resource "aws_cloudfront_origin_access_control" "oac" {
    name                              = "${var.origin_id}-oac"
    description                       = "OAC for ${var.origin_id}"
    origin_access_control_origin_type = "s3"
    signing_behavior                  = "always"
    signing_protocol                  = "sigv4"
}

resource "aws_cloudfront_distribution" "cdn" {

    enabled = true

    # デフォルトのページ
    default_root_object = "index.html"

    # デフォルトのキャッシュ動作定義
    default_cache_behavior {
        target_origin_id       = var.origin_id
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

    restrictions {
        geo_restriction {
            restriction_type = "none"
        }
    }

    lifecycle {
        create_before_destroy = true
    }
}


# CloudFront OACからのアクセスを許可するバケットポリシー
# cloudfront_distribution_arn が指定された場合にのみ適用
resource "aws_s3_bucket_policy" "cloudfront_oac_policy" {
  count = var.s3_bucket_id != null ? 1 : 0
  bucket = var.s3_bucket_id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowCloudFrontServicePrincipal"
        Effect    = "Allow"
        Principal = { Service = "cloudfront.amazonaws.com" }
        Action    = "s3:GetObject"
        Resource  = "${var.s3_bucket_arn}/*"
        Condition = {
          StringEquals = {
            "AWS:SourceArn" = aws_cloudfront_distribution.cdn.arn
          }
        }
      }
    ]
  })
}

output "domain_name" {
    value = aws_cloudfront_distribution.cdn.domain_name
}

output "zone_id" {
    value =aws_cloudfront_distribution.cdn.hosted_zone_id
}