locals {
  # Naming convention
  common_tags = {
    Environment   = var.environment
    Project       = var.project_name
    Owner         = var.owner
    ManagedBy     = "Terraform"
    CostCenter    = var.cost_center
    CreatedDate   = formatdate("YYYY-MM-DD", timestamp())
  }

  # Resource naming
  resource_prefix = "${var.project_name}"
  
  # Network configuration
  vnet_address_space = var.vnet_address_space
  subnet_address_prefixes = var.subnet_address_prefixes
}
