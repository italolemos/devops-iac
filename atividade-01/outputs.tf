output "ip_publico_instancia" {
  description = "IP publico da instancia EC2 criada"
  value       = module.servidor_web.ip_publico
}

output "dns_publico_instancia" {
  description = "DNS publico da instancia EC2 criada"
  value       = module.servidor_web.dns_publico
}

output "environment" {
  description = "Workspace utilizado."
  value       = terraform.workspace
}
