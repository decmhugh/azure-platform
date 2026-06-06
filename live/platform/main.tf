data "azurerm_management_group" "root" {
  name = var.root_management_group_name
}

module "management_groups" {
  source = "../../modules/management-groups"

  platform_name              = "platform"
  connectivity_name          = "connectivity"
  identity_name              = "identity"
  landing_zones_name         = "landing-zones"
  sandbox_name               = "sandbox"
  tenant_root_name           = "tenant-shards"
  platform_display_name      = "Platform"
  connectivity_display_name  = "Connectivity"
  identity_display_name      = "Identity"
  landing_zones_display_name = "Landing Zones"
  sandbox_display_name       = "Sandbox"
  tenant_root_display_name   = "Tenant Shards"
  tenant_shard_groups        = var.tenant_shard_groups
  root_management_group_name = data.azurerm_management_group.root.name
}

module "shared_resource_group" {
  source = "../../modules/resource-group"

  name     = "rg-platform-${var.environment}"
  location = var.location
  tags     = local.platform_tags
}

module "networking" {
  source = "../../modules/networking"

  resource_group_name = module.shared_resource_group.name
  location            = var.location
  vnet_name           = var.shared_platform_network.vnet_name
  address_space       = var.shared_platform_network.address_space
  subnets             = var.shared_platform_network.subnets
  tags                = local.platform_tags
}

module "monitoring" {
  source = "../../modules/monitoring"

  resource_group_name = module.shared_resource_group.name
  location            = var.location
  workspace_name      = "law-platform-${var.environment}"
  retention_in_days   = var.log_analytics_retention_days
  tags                = local.platform_tags
  email_receivers     = var.monitoring_email_receivers
}

module "key_vault" {
  source = "../../modules/key-vault"

  resource_group_name           = module.shared_resource_group.name
  location                      = var.location
  name                          = "kv-platform-${var.environment}"
  tenant_id                     = null
  tags                          = local.platform_tags
  public_network_access_enabled = false
}

module "policy_assignments" {
  source = "../../modules/policy-assignments"

  assignments = var.policy_assignments
}

module "rbac" {
  source = "../../modules/rbac"

  assignments = var.role_assignments
}
