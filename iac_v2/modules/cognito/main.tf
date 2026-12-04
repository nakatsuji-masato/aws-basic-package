################################################################################
# Cognito
################################################################################

locals {
  name                  = "${var.prefix}-${var.name}"  
  user_pool_name        = "${local.name}-user-pool"
  user_pool_client_name = "${local.name}-client"
  identity_pool_name    = "${local.name}-identity"
}

// SNS認証用
resource "aws_iam_role" "cognito_sms_role" {
  count = var.mfa_sms ? 1 : 0
  name = "${local.name}-Cognito-SMS-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          Service = "cognito-idp.amazonaws.com"
        },
        Action = "sts:AssumeRole",
        Condition = {
          StringEquals = {
            "sts:ExternalId" = "${local.name}-your-external-id"
          }
        }
      }
    ]
  })
}

// SMS認証用、IAMポリシー設定
resource "aws_iam_role_policy" "cognito_sms_policy" {
  count = var.mfa_sms ? 1 : 0
  name = "${local.name}-Cognito-SMS-Policy"
  role = aws_iam_role.cognito_sms_role[0].id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "sns:Publish"
        ],
        Resource = "*"
      }
    ]
  })
}

// Create User Pool
resource "aws_cognito_user_pool" "pool" {
  name = local.user_pool_name
  region = var.region

  # パスワードポリシー
  password_policy {
    minimum_length    = 8
    require_lowercase = true
    require_numbers   = true
    require_symbols   = true
    require_uppercase = true
  }

  # MfaConfigurationは "OFF", "ON", "OPTIONAL" のいずれか
  mfa_configuration = var.mfa_configuration

  # SMS Case
  dynamic sms_configuration {
    for_each = var.mfa_sms ? [1] : []
    content {
      external_id    = "${local.name}-your-external-id"
      sns_caller_arn = aws_iam_role.cognito_sms_role[0].arn
    }
  }
  
  auto_verified_attributes = var.mfa_configuration == "OPTIONAL" ? [ "email", "phone_number"] : var.mfa_sms ? [ "phone_number" ] : [ "email" ]
  
  #TOTP Case
  dynamic software_token_mfa_configuration {
    for_each = var.mfa_totp ? [1] : []
    content {
      enabled = true
    }
  }

  # ユーザーがサインアップできるかどうか
  admin_create_user_config {
    allow_admin_create_user_only = false
  
    # 招待メッセージのテンプレート
    invite_message_template {
      email_message = var.invite_message_template_email_message
      email_subject = var.invite_message_template_email_subject
      sms_message   = var.invite_message_template_sms_message
    }
  }

  # ユーザーがサインアップ時に指定する必要がある属性
  schema {
    name                     = "email"
    attribute_data_type      = "String"
    mutable                  = false
    required                 = true
    string_attribute_constraints {
      min_length = 1
      max_length = 2048
    }
  }

  # ユーザー名として使用する属性
  # ※ これ変更するとユーザープールが再作成されてしまうので注意
  alias_attributes = ["email"]

  tags = var.tags 
  
  # 検証メッセージのテンプレート
  verification_message_template {
    default_email_option  = var.verification_message_template_email_option
    email_message         = var.verification_message_template_email_message
    email_subject         = var.verification_message_template_email_subject
    sms_message           = var.verification_message_template_sms_message
  }

  # トリガー実施Lambdaの追加
  dynamic lambda_config {
    for_each = var.post_authentication != null || var.pre_sign_up != null ? [1] : []
    content {
      post_authentication = var.post_authentication != null ? var.post_authentication.arn : null
      pre_sign_up         = var.pre_sign_up != null ? var.pre_sign_up.arn : null
    }
  } 
}

# ログイン時の実行用Lambdaの指定がある場合は権限許可を追加
resource "aws_lambda_permission" "allow_cognito" {
  count         = var.post_authentication != null || var.pre_sign_up != null ? 1 : 0
  statement_id  = "AllowExecutionFromCognito"
  action        = "lambda:InvokeFunction"
  function_name = var.post_authentication.name
  principal     = "cognito-idp.amazonaws.com"
  source_arn    = aws_cognito_user_pool.pool.arn
}

# Create User Pool Client
resource "aws_cognito_user_pool_client" "client" {
  name         = local.user_pool_client_name
  user_pool_id = aws_cognito_user_pool.pool.id

  # トークンの有効期限
  access_token_validity  = var.access_token_validity
  id_token_validity      = var.id_token_validity
  refresh_token_validity = var.refresh_token_validity

  # クライアントが使用できるOAuthフロー
  allowed_oauth_flows                  = var.allowed_oauth_flows
  allowed_oauth_flows_user_pool_client = var.allowed_oauth_flows_user_pool_client
  allowed_oauth_scopes                 = var.allowed_oauth_scopes

  # 認証後のリダイレクト先URL
  callback_urls = var.callback_urls

  # ログアウト後のリダイレクト先URL
  logout_urls = var.logout_urls

  # クライアントシークレットを生成しない (SPAなどの公開クライアント向け)
  generate_secret = false

  # 許可する認証プロバイダー
  supported_identity_providers = [ "COGNITO" ]
}

################################################################################
# Cognito Identity Pool
################################################################################

resource "aws_cognito_identity_pool" "identity_pool" {
  identity_pool_name               = local.identity_pool_name
  region                           = var.region
  allow_unauthenticated_identities = false # 未認証ユーザーのアクセスを許可しない

  # ユーザープールを認証プロバイダーとして設定
  cognito_identity_providers {
    client_id               = aws_cognito_user_pool_client.client.id
    provider_name           = aws_cognito_user_pool.pool.endpoint
    server_side_token_check = false
  }

  tags = var.tags
}

# Cognitoで認証されたユーザーが引き受けるIAMロール
resource "aws_iam_role" "cognito_authenticated_role" {
  name = "${local.user_pool_name}-cognito-authenticated-role"

  # このロールを引き受けることができるエンティティ（ここではCognito IDプール）を定義
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = "cognito-identity.amazonaws.com"
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          "StringEquals" = {
            # module.cognito.identity_pool_id を参照して、このIDプールからの要求のみを許可
            "cognito-identity.amazonaws.com:aud" = aws_cognito_identity_pool.identity_pool.id
          }
          "ForAnyValue:StringLike" = {
            "cognito-identity.amazonaws.com:amr" = "authenticated"
          }
        }
      }
    ]
  })

  tags = {
    Name        = "${var.prefix}-cognito-authenticated-role"
    Environment = var.environment
  }
  
}


# IAMアクセスポリシー 
resource "aws_iam_role_policy" "s3_authenticated_policy" {
  count = var.access_s3 != null ? 1 : 0

  name = "${local.user_pool_name}-cognito-authenticated-policy"
  role = aws_iam_role.cognito_authenticated_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [ "s3:PutObject", "s3:GetObject", "s3:DeleteObject", "s3:ListBucket" ]
        Resource = [
          "arn:aws:s3:::${var.access_s3.bucket}/*",
          "arn:aws:s3:::${var.access_s3.bucket}",
        ]
      }
    ]
  })
}




################################################################################
# Cognito Identity Pool Roles Attachment
################################################################################

resource "aws_cognito_identity_pool_roles_attachment" "identity_pool_roles" {
  identity_pool_id = aws_cognito_identity_pool.identity_pool.id
  region = var.region

  roles = {
    authenticated = aws_iam_role.cognito_authenticated_role.arn
  }
}