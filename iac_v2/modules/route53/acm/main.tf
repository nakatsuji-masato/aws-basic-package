resource "aws_acm_certificate" "acm" {
    domain_name       = var.domain
    validation_method = var.method
    region            = var.region

    // 同じ証明書で複数の証明書を扱いたい場合
    subject_alternative_names = var.subject_alternative_names

    lifecycle {
        // 作成前に既存証明書の削除
        create_before_destroy = true
    }

    tags = {
        Name = var.domain
    }
}
