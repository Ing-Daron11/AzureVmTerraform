# Variables del módulo de Networking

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

variable "vnet_address_space" {
  type        = list(string)
  description = "Espacio de direcciones de la VNet"
}

variable "subnet_address_prefixes" {
  type        = list(string)
  description = "Prefijos de direcciones de la subred"
}

variable "allowed_ssh_ips" {
  type        = list(string)
  description = "IPs permitidas para SSH"
  default     = ["0.0.0.0/0"]
}

variable "enable_http" {
  type        = bool
  description = "Habilitar regla HTTP"
  default     = false
}

variable "enable_https" {
  type        = bool
  description = "Habilitar regla HTTPS"
  default     = false
}

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes para todos los recursos"
  default     = {}
}
