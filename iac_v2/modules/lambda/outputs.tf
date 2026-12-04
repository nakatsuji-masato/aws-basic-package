output "arn" {
  value = aws_lambda_function.lambda.arn
}
output "name" {
  value = aws_lambda_function.lambda.function_name
}
output "source_code_hash" {
  value = aws_lambda_function.lambda.source_code_hash
}