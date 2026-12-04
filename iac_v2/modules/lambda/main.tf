# ----------------------------------------------------------
# Lambda関数 module
# ----------------------------------------------------------

locals {
  name      = "${var.prefix}-${var.function_name}"
  filePath  = "${var.filePath}${var.function_name}.zip"
}

# IAMロール作成
resource "aws_iam_role" "lambda_role" {
  name = "${local.name}-exec-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = "sts:AssumeRole",
        Effect = "Allow",
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# IAMポリシー作成
resource "aws_iam_policy" "lambda_policy" {
  count = var.policyStatements != null ? 1 : 0
  name = "${local.name}-policy"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = var.policyStatements
  })
}

# 上記ロールにデフォルトのポリシーをアタッチ
resource "aws_iam_role_policy_attachment" "lambda_basic_execution_add_policy" {
  count = var.policyStatements != null ? 1 : 0
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.lambda_policy[count.index].arn
}

# 上記ロールにデフォルトのポリシーをアタッチ
resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# VPC接続用のポリシーをアタッチ (VPC設定がある場合のみ)
resource "aws_iam_role_policy_attachment" "lambda_vpc_execution" {
  count      = var.vpc_subnet_ids != null ? 1 : 0
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

# Lambda関数
resource "aws_lambda_function" "lambda" {
  function_name = local.name
  region        = var.region
  role          = aws_iam_role.lambda_role.arn
  description   = var.description
  memory_size   = var.memorySize
  handler       = var.handler
  runtime       = var.runtime
  filename      = local.filePath
  timeout       = var.timeout
  source_code_hash = filebase64sha256(local.filePath)

  # VPC設定
  dynamic vpc_config {
    for_each = var.vpc_subnet_ids != null ? [1] : []
    content {
      subnet_ids         = var.vpc_subnet_ids
      security_group_ids = var.vpc_security_group_ids
    }
  }

  environment {
    variables = var.environment_variables
  }
}