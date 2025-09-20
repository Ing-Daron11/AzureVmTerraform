# Variables del módulo de Monitoring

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

variable "vm_id" {
  type        = string
  description = "ID de la máquina virtual a monitorear"
}

variable "enable_monitoring" {
  type        = bool
  description = "Habilitar monitoring"
  default     = true
}

variable "enable_application_insights" {
  type        = bool
  description = "Habilitar Application Insights"
  default     = false
}

variable "enable_alerts" {
  type        = bool
  description = "Habilitar alertas"
  default     = true
}

variable "log_analytics_sku" {
  type        = string
  description = "SKU de Log Analytics"
  default     = "PerGB2018"
}

variable "log_retention_days" {
  type        = number
  description = "Días de retención de logs"
  default     = 30
}

variable "alert_email_addresses" {
  type        = list(string)
  description = "Direcciones de email para alertas"
  default     = []
}

variable "cpu_threshold" {
  type        = number
  description = "Umbral de CPU para alertas (%)"
  default     = 80
}

variable "memory_threshold" {
  type        = number
  description = "Umbral de memoria para alertas (bytes)"
  default     = 1073741824 # 1GB
}

variable "disk_threshold" {
  type        = number
  description = "Umbral de disco para alertas (%)"
  default     = 85
}

variable "common_tags" {
  type        = map(string)
  description = "Tags comunes para todos los recursos"
  default     = {}
}
