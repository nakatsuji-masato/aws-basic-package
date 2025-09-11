# (var.sslがtrueの場合) ACM ARNを出力
output "acm_arn" {
  value = aws_acm_certificate_validation.cert_validation.certificate_arn
}