output "ip_publica" {
  description = "IP pública de la máquina virtual"
  value       = module.infra.public_ip
}

output "id_servidor" {
  description = "ID de la máquina virtual"
  value       = module.infra.vm_id
}
