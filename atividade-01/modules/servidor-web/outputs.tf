output "ip_publico" {
  description = "IP publico da instancia criada por este modulo."
  value       = aws_instance.web.public_ip
}

output "dns_publico" {
  description = "DNS publico da instancia criada por este modulo."
  value       = aws_instance.web.public_dns
}

output "security_group_id" {
  description = "ID do Security Group criado por este modulo."
  value       = aws_security_group.web.id
}

output "instancia_id" {
  description = "ID instancia EC2"
  value       = aws_instance.web.id   
}
