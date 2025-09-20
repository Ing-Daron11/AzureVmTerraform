# Outputs principales
output "public_ip" {
  description = "Dirección IP pública de la máquina virtual"
  value       = module.networking.public_ip_address
}

output "vm_name" {
  description = "Nombre de la máquina virtual"
  value       = module.compute.vm_name
}

output "vm_id" {
  description = "ID de la máquina virtual"
  value       = module.compute.vm_id
}

output "vm_private_ip" {
  description = "IP privada de la máquina virtual"
  value       = module.compute.vm_private_ip
}

# Outputs de seguridad (simplificado para académico)
output "admin_password" {
  description = "Contraseña del administrador"
  value       = var.admin_password
  sensitive   = true
}

# Outputs de red
output "vnet_id" {
  description = "ID de la red virtual"
  value       = module.networking.vnet_id
}

output "subnet_id" {
  description = "ID de la subred"
  value       = module.networking.subnet_id
}

# Outputs de monitoring (opcional para académico)
output "log_analytics_workspace_id" {
  description = "ID del workspace de Log Analytics"
  value       = var.enable_monitoring ? module.monitoring[0].log_analytics_workspace_id : null
}

# Información de conexión (simplificado para académico)
output "rdp_connection_info" {
  description = "Información para conectarse a la VM"
  value       = "Usuario: ${var.admin_username}, IP: ${module.networking.public_ip_address}, Contraseña: ${var.admin_password}"
  sensitive   = true
}

output "resource_group_name" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.rg.name
}
