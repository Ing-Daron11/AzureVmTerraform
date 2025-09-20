# Outputs del módulo de Monitoring

output "log_analytics_workspace_id" {
  description = "ID del workspace de Log Analytics"
  value       = var.enable_monitoring ? azurerm_log_analytics_workspace.law[0].id : null
}

output "log_analytics_workspace_name" {
  description = "Nombre del workspace de Log Analytics"
  value       = var.enable_monitoring ? azurerm_log_analytics_workspace.law[0].name : null
}

output "application_insights_id" {
  description = "ID de Application Insights"
  value       = var.enable_application_insights ? azurerm_application_insights.app_insights[0].id : null
}

output "application_insights_instrumentation_key" {
  description = "Clave de instrumentación de Application Insights"
  value       = var.enable_application_insights ? azurerm_application_insights.app_insights[0].instrumentation_key : null
  sensitive   = true
}

output "action_group_id" {
  description = "ID del grupo de acción"
  value       = var.enable_monitoring && var.enable_alerts ? azurerm_monitor_action_group.ag[0].id : null
}
