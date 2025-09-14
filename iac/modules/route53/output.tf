output "zone_id" {
  value = aws_route53_zone.r53.zone_id
}

output "name_server" {
  value = aws_route53_zone.r53.name_servers
}