/* 
Módulo de Monitoring para Azure VM
Este módulo maneja logging, monitoring y alertas
*/

# Log Analytics Workspace
resource "azurerm_log_analytics_workspace" "law" {
  count               = var.enable_monitoring ? 1 : 0
  name                = "${var.resource_prefix}-law"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.log_analytics_sku
  retention_in_days   = var.log_retention_days

  tags = var.common_tags
}

# Application Insights
resource "azurerm_application_insights" "app_insights" {
  count               = var.enable_application_insights ? 1 : 0
  name                = "${var.resource_prefix}-app-insights"
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = var.enable_monitoring ? azurerm_log_analytics_workspace.law[0].id : null
  application_type    = "web"

  tags = var.common_tags
}

# Action Group para alertas
resource "azurerm_monitor_action_group" "ag" {
  count               = var.enable_monitoring && var.enable_alerts ? 1 : 0
  name                = "${var.resource_prefix}-ag"
  resource_group_name = var.resource_group_name
  short_name          = "vm-alerts"

  dynamic "email_receiver" {
    for_each = var.alert_email_addresses
    content {
      name          = "email-${email_receiver.key}"
      email_address = email_receiver.value
    }
  }

  tags = var.common_tags
}

# Alertas de CPU
resource "azurerm_monitor_metric_alert" "cpu_alert" {
  count               = var.enable_monitoring && var.enable_alerts ? 1 : 0
  name                = "${var.resource_prefix}-cpu-alert"
  resource_group_name = var.resource_group_name
  scopes              = [var.vm_id]
  description         = "Alerta cuando el uso de CPU es alto"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = var.cpu_threshold
  }

  action {
    action_group_id = azurerm_monitor_action_group.ag[0].id
  }

  tags = var.common_tags
}

# Alertas de memoria
resource "azurerm_monitor_metric_alert" "memory_alert" {
  count               = var.enable_monitoring && var.enable_alerts ? 1 : 0
  name                = "${var.resource_prefix}-memory-alert"
  resource_group_name = var.resource_group_name
  scopes              = [var.vm_id]
  description         = "Alerta cuando el uso de memoria es alto"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Available Memory Bytes"
    aggregation      = "Average"
    operator         = "LessThan"
    threshold        = var.memory_threshold
  }

  action {
    action_group_id = azurerm_monitor_action_group.ag[0].id
  }

  tags = var.common_tags
}

# Alertas de disco
resource "azurerm_monitor_metric_alert" "disk_alert" {
  count               = var.enable_monitoring && var.enable_alerts ? 1 : 0
  name                = "${var.resource_prefix}-disk-alert"
  resource_group_name = var.resource_group_name
  scopes              = [var.vm_id]
  description         = "Alerta cuando el espacio en disco es bajo"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "OS Disk Used Percentage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = var.disk_threshold
  }

  action {
    action_group_id = azurerm_monitor_action_group.ag[0].id
  }

  tags = var.common_tags
}

# Diagnostic Settings para la VM
resource "azurerm_monitor_diagnostic_setting" "vm_diagnostics" {
  count                      = var.enable_monitoring ? 1 : 0
  name                       = "${var.resource_prefix}-vm-diagnostics"
  target_resource_id         = var.vm_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law[0].id

  enabled_log {
    category = "VmHealth"
  }

  enabled_log {
    category = "BootDiagnostics"
  }

  enabled_log {
    category = "SerialConsole"
  }

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}
