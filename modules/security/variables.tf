# Variables del módulo de Security (simplificado para académico)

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

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes para todos los recursos"
  default     = {}
}
