# Outputs del módulo de Networking

output "vnet_id" {
  description = "ID de la red virtual"
  value       = azurerm_virtual_network.vnet.id
}

output "vnet_name" {
  description = "Nombre de la red virtual"
  value       = azurerm_virtual_network.vnet.name
}

output "subnet_id" {
  description = "ID de la subred"
  value       = azurerm_subnet.subnet.id
}

output "subnet_name" {
  description = "Nombre de la subred"
  value       = azurerm_subnet.subnet.name
}

output "public_ip_id" {
  description = "ID de la IP pública"
  value       = azurerm_public_ip.public_ip.id
}

output "public_ip_address" {
  description = "Dirección IP pública"
  value       = azurerm_public_ip.public_ip.ip_address
}

output "network_interface_id" {
  description = "ID de la interfaz de red"
  value       = azurerm_network_interface.nic.id
}

output "network_security_group_id" {
  description = "ID del grupo de seguridad de red"
  value       = azurerm_network_security_group.nsg.id
}
