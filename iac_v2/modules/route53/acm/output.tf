output "arn" {
    value = aws_acm_certificate.acm.arn
}

output "domain_validation_options" {
    value = aws_acm_certificate.acm.domain_validation_options
}