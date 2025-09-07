# ==========================================================
# (Route53) nktj2025.xyz
# ==========================================================

variable "s3arn" {
    type = string
    default = ""
}

module "nktj2025xyz" {
    source = "../../../modules/route53"

    domain = "nktj2025.xyz"

    /*
    records = [ 
        {
            type    = "A"
            name    = "nktj2025.xyz"
            ttl     = 3600
            records = [ "16.0.0.3" ]
        }
    ]
    */
}