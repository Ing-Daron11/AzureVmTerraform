# Módulo de Compute simplificado para entorno académico
# Este módulo maneja la máquina virtual con autenticación por contraseña

# Máquina virtual Linux
resource "azurerm_linux_virtual_machine" "vm" {
  name                = "${var.resource_prefix}-vm"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password

  # Configuración de autenticación (solo contraseña para académico)
  disable_password_authentication = false

  network_interface_ids = [var.network_interface_id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.storage_account_type
    disk_size_gb         = var.disk_size_gb
  }

  source_image_reference {
    publisher = var.vm_image.publisher
    offer     = var.vm_image.offer
    sku       = var.vm_image.sku
    version   = var.vm_image.version
  }

  # Configuración de boot diagnostics
  boot_diagnostics {
    storage_account_uri = var.boot_diagnostics_storage_uri
  }

  # Configuración de identidad
  identity {
    type = "SystemAssigned"
  }

  tags = var.common_tags
}

# Extensión de VM para configuración inicial
resource "azurerm_virtual_machine_extension" "vm_extension" {
  count                      = var.enable_vm_extension ? 1 : 0
  name                       = "${var.resource_prefix}-vm-extension"
  virtual_machine_id         = azurerm_linux_virtual_machine.vm.id
  publisher                  = "Microsoft.Azure.Extensions"
  type                       = "CustomScript"
  type_handler_version       = "2.1"
  auto_upgrade_minor_version = true

  settings = jsonencode({
    script = base64encode(var.custom_script)
  })

  tags = var.common_tags
}

# Managed Disk adicional (opcional)
resource "azurerm_managed_disk" "additional_disk" {
  count                = var.enable_additional_disk ? 1 : 0
  name                 = "${var.resource_prefix}-additional-disk"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = var.additional_disk_type
  create_option        = "Empty"
  disk_size_gb         = var.additional_disk_size

  tags = var.common_tags
}

# Asociar disco adicional a la VM
resource "azurerm_virtual_machine_data_disk_attachment" "additional_disk" {
  count              = var.enable_additional_disk ? 1 : 0
  managed_disk_id    = azurerm_managed_disk.additional_disk[0].id
  virtual_machine_id = azurerm_linux_virtual_machine.vm.id
  lun                = "10"
  caching            = "ReadWrite"
}
