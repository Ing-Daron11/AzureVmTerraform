# Outputs del módulo de Compute

output "vm_id" {
  description = "ID de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.id
}

output "vm_name" {
  description = "Nombre de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "vm_private_ip" {
  description = "IP privada de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.private_ip_address
}

output "vm_public_ip" {
  description = "IP pública de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.public_ip_address
}

output "vm_identity" {
  description = "Identidad de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.identity
}

output "admin_password" {
  description = "Contraseña del administrador"
  value       = var.admin_password
  sensitive   = true
}

output "additional_disk_id" {
  description = "ID del disco adicional"
  value       = var.enable_additional_disk ? azurerm_managed_disk.additional_disk[0].id : null
}
