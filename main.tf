# Grupo de recursos
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name != "" ? var.resource_group_name : "${local.resource_prefix}-rg"
  location = var.location

  tags = local.common_tags
}

# Módulo de Security (simplificado para académico)
module "security" {
  source = "./modules/security"

  resource_prefix     = local.resource_prefix
  location           = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  common_tags        = local.common_tags
}

# Módulo de Networking
module "networking" {
  source = "./modules/networking"

  resource_prefix           = local.resource_prefix
  location                 = azurerm_resource_group.rg.location
  resource_group_name      = azurerm_resource_group.rg.name
  vnet_address_space       = local.vnet_address_space
  subnet_address_prefixes  = local.subnet_address_prefixes
  allowed_ssh_ips          = ["0.0.0.0/0"]  # Acceso abierto para académico
  enable_http              = var.enable_http
  enable_https             = false  # HTTPS cuesta más
  common_tags              = local.common_tags
}

# Módulo de Compute
module "compute" {
  source = "./modules/compute"

  resource_prefix              = local.resource_prefix
  location                    = azurerm_resource_group.rg.location
  resource_group_name         = azurerm_resource_group.rg.name
  network_interface_id        = module.networking.network_interface_id
  vm_size                     = var.vm_size
  admin_username              = var.admin_username
  admin_password              = var.admin_password
  vm_image                    = var.vm_image
  storage_account_type        = var.storage_account_type
  enable_vm_extension         = false  # Sin extensiones costosas
  enable_additional_disk      = false  # Sin discos adicionales
  common_tags                 = local.common_tags

  depends_on = [module.security, module.networking]
}

# Módulo de Monitoring (opcional para académico)
module "monitoring" {
  count  = var.enable_monitoring ? 1 : 0
  source = "./modules/monitoring"

  resource_prefix              = local.resource_prefix
  location                    = azurerm_resource_group.rg.location
  resource_group_name         = azurerm_resource_group.rg.name
  vm_id                       = module.compute.vm_id
  enable_monitoring           = var.enable_monitoring
  enable_application_insights = false  # Costoso
  enable_alerts               = false  # Costoso
  alert_email_addresses       = []
  common_tags                 = local.common_tags

  depends_on = [module.compute]
}
