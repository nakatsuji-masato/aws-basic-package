# ==========================================================
# (Route53) nktj2025.xyz
# ==========================================================

variable "alias_name" {
    type = string
}

variable "alias_zone" {
    type = string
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
            alias = {
              name = var.alias_name
              zone_id = var.alias_zone
              evaluate_target_health = true
            }
        }
    ]
*/
}