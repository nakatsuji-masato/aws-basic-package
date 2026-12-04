# リソースの定義
resource "aws_api_gateway_resource" "resources" {
  rest_api_id = var.api.id
  parent_id   = var.api.root_resource_id 
  region      = var.region
  path_part   = var.root
}

# メソッドの定義
resource "aws_api_gateway_method" "method" {
  rest_api_id   = var.api.id
  resource_id   = aws_api_gateway_resource.resources.id
  http_method   = var.method
  region        = var.region
  authorization = var.authorization != null ? var.authorization : "NONE"
  authorizer_id = var.authorizer_id 
}

# (CORS用) OPTIONSメソッドの定義
resource "aws_api_gateway_method" "cors_method" {
  # corsがtrueの場合のみ実施
  count = var.cors ? 1 : 0
  rest_api_id   = var.api.id
  resource_id   = aws_api_gateway_resource.resources.id
  region        = var.region
  http_method   = "OPTIONS"
  authorization = "NONE"
}

# (CORS用) Mock Integrationの設定
resource "aws_api_gateway_integration" "options_integration" {
  # corsがtrueの場合のみ実施
  count = var.cors ? 1 : 0
  rest_api_id   = var.api.id
  region        = var.region
  resource_id   = aws_api_gateway_resource.resources.id
  http_method   = aws_api_gateway_method.cors_method[0].http_method
  type          = "MOCK"
  request_templates = {
    "application/json" = "{\"statusCode\": 200}"
  }
}

# (CORS用) CORSレスポンスヘッダーの設定
resource "aws_api_gateway_method_response" "options_cors_response_200" {
  # corsがtrueの場合のみ実施
  count = var.cors ? 1 : 0
  rest_api_id   = var.api.id
  region        = var.region
  resource_id   = aws_api_gateway_resource.resources.id
  http_method   = aws_api_gateway_method.cors_method[0].http_method
  status_code   = "200"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = true
    "method.response.header.Access-Control-Allow-Methods" = true
    "method.response.header.Access-Control-Allow-Origin"  = true
  }
}

# (CORS用) CORSレスポンスヘッダーの設定 (Integration Response)
resource "aws_api_gateway_integration_response" "options_cors_integration_response" {
  # corsがtrueの場合のみ実施
  count = var.cors ? 1 : 0
  rest_api_id   = var.api.id
  region        = var.region
  resource_id   = aws_api_gateway_resource.resources.id
  http_method   = aws_api_gateway_method.cors_method[0].http_method
  status_code   = aws_api_gateway_method_response.options_cors_response_200[0].status_code
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key'"
    "method.response.header.Access-Control-Allow-Methods" = "'${var.method}, OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'*'"
  }
  response_templates = {
    "application/json" = ""
  }
  # OPTIONSメソッド用のMOCK Integrationが作成された後にこのリソースが作成されるように依存関係を明示的に定義
  depends_on = [
    aws_api_gateway_integration.options_integration
  ]
}

# Lambdaとの統合設定
resource "aws_api_gateway_integration" "lambda_integration" {
  rest_api_id = var.api.id
  region      = var.region
  resource_id = aws_api_gateway_resource.resources.id
  http_method = aws_api_gateway_method.method.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:${var.region}:lambda:path/2015-03-31/functions/${var.lambda.arn}/invocations"
  // ↓使わなくても空でも入れないと勝手にchange扱いされる
  cache_key_parameters = []
  request_parameters   = {}
  request_templates    = {}
}

# Lambda 呼び出し許可
resource "aws_lambda_permission" "allow_apigw" {
  statement_id  = "AllowExecutionFromAPIGateway"
  region        = var.region
  action        = "lambda:InvokeFunction"
  function_name = var.lambda.name
  principal     = "apigateway.amazonaws.com"
  # REST APIの特定のエンドポイントからの呼び出しを許可する
  # arn:${partition}:execute-api:${region}:${account_id}:${api_id}/${stage}/${http_method}${resource_path}
  # stageはどのステージでも良いため*を指定
  source_arn = "arn:aws:execute-api:${var.region}:${var.account_id}:${var.api.id}/*/${aws_api_gateway_method.method.http_method}${aws_api_gateway_resource.resources.path}"
}
