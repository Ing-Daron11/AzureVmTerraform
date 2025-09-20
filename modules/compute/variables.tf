# Variables del módulo de Compute

variable "resource_prefix" {
  type        = string
  description = "Prefijo para nombrar los recursos"
}

variable "location" {
  type        = string
  description = "Ubicación de los recursos"
}

variable "resource_group_name" {
  type        = string
  description = "Nombre del grupo de recursos"
}

variable "network_interface_id" {
  type        = string
  description = "ID de la interfaz de red"
}

variable "vm_size" {
  type        = string
  description = "Tamaño de la máquina virtual"
  default     = "Standard_B1s"
}

variable "admin_username" {
  type        = string
  description = "Usuario administrador de la VM"
}

variable "admin_password" {
  type        = string
  description = "Contraseña del administrador"
  default     = ""
  sensitive   = true
}

variable "vm_image" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  description = "Imagen de la máquina virtual"
}

# Variables simplificadas para entorno académico

variable "storage_account_type" {
  type        = string
  description = "Tipo de almacenamiento para el disco"
  default     = "Standard_LRS"
}

variable "disk_size_gb" {
  type        = number
  description = "Tamaño del disco en GB"
  default     = 30
}

variable "boot_diagnostics_storage_uri" {
  type        = string
  description = "URI de la cuenta de almacenamiento para boot diagnostics"
  default     = ""
}

variable "enable_vm_extension" {
  type        = bool
  description = "Habilitar extensión de VM"
  default     = false
}

variable "custom_script" {
  type        = string
  description = "Script personalizado para la extensión de VM"
  default     = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install -y htop curl wget git
    echo "VM configurada correctamente" > /tmp/vm-ready.txt
  EOT
}

variable "enable_additional_disk" {
  type        = bool
  description = "Habilitar disco adicional"
  default     = false
}

variable "additional_disk_type" {
  type        = string
  description = "Tipo del disco adicional"
  default     = "Standard_LRS"
}

variable "additional_disk_size" {
  type        = number
  description = "Tamaño del disco adicional en GB"
  default     = 10
}

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes para todos los recursos"
  default     = {}
}
