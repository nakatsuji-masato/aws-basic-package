output "certificate_arn" {
    description = "ACM Certificate ARN"    
    value = acm ? aws_acm_certificate_validation.r53_acm_cert_validation.certificate_arn : ""
}