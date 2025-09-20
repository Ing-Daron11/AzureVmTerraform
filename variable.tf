# Variables de entorno y proyecto
variable "environment" {
  type        = string
  default     = "dev"
  description = "Ambiente de despliegue (dev, staging, prod)"
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "El ambiente debe ser dev, staging o prod."
  }
}

variable "project_name" {
  type        = string
  default     = "daron-vm"
  description = "Nombre del proyecto"
}

variable "owner" {
  type        = string
  default     = "DevOps Team"
  description = "Propietario del proyecto"
}

variable "cost_center" {
  type        = string
  default     = "IT"
  description = "Centro de costos"
}

# Variables de ubicación
variable "location" {
  type        = string
  default     = "East US"
  description = "Ubicación de la infraestructura"
}

variable "resource_group_name" {
  type        = string
  default     = ""
  description = "Nombre del grupo de recursos (se genera automáticamente si está vacío)"
}

# Variables de red
variable "vnet_address_space" {
  type        = list(string)
  default     = ["10.0.0.0/16"]
  description = "Espacio de direcciones de la VNet"
}

variable "subnet_address_prefixes" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "Prefijos de direcciones de la subred"
}

# Variables de la VM
variable "vm_size" {
  type        = string
  default     = "Standard_B1s"
  description = "Tamaño de la máquina virtual"
}

variable "admin_username" {
  type        = string
  default     = "azureuser"
  description = "Usuario administrador de la VM"
  validation {
    condition     = length(var.admin_username) >= 3
    error_message = "El nombre de usuario debe tener al menos 3 caracteres."
  }
}

variable "vm_image" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }
  description = "Imagen de la máquina virtual"
}

# Variables de seguridad (simplificado para académico)
variable "admin_password" {
  type        = string
  default     = "AzurePassword123!"
  description = "Contraseña del usuario administrador de la VM"
  sensitive   = true
}

# Variables de red (también simplificado)
variable "enable_http" {
  type        = bool
  default     = true
  description = "Habilitar acceso HTTP (útil para proyectos web)"
}

# Variables de almacenamiento
variable "storage_account_type" {
  type        = string
  default     = "Standard_LRS"
  description = "Tipo de cuenta de almacenamiento para el disco"
  validation {
    condition     = contains(["Standard_LRS", "Standard_GRS", "Standard_RAGRS", "Premium_LRS"], var.storage_account_type)
    error_message = "El tipo de almacenamiento debe ser uno de: Standard_LRS, Standard_GRS, Standard_RAGRS, Premium_LRS."
  }
}

# Variables simplificadas para entorno académico
variable "enable_monitoring" {
  type        = bool
  default     = false
  description = "Habilitar monitoring (deshabilitado para ahorrar costos)"
}

variable "enable_vm_extension" {
  type        = bool
  default     = false
  description = "Habilitar extensiones de VM (deshabilitado para ahorrar costos)"
}

variable "enable_additional_disk" {
  type        = bool
  default     = false
  description = "Habilitar disco adicional (deshabilitado para ahorrar costos)"
}

variable "enable_https" {
  type        = bool
  default     = false
  description = "Habilitar HTTPS (deshabilitado para ahorrar costos)"
}
