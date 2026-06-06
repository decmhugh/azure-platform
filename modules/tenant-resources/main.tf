locals {
  normalized_tenant = lower(replace(replace(replace(var.tenant_code, "-", ""), "_", ""), " ", ""))
  normalized_shard  = lower(replace(replace(replace(var.shard_code, "-", ""), "_", ""), " ", ""))
  unique_suffix     = substr(sha1("${local.normalized_tenant}-${local.normalized_shard}-${var.environment}"), 0, 6)

  resolved_resource_group_name = coalesce(var.resource_group_name, "rg-${local.normalized_tenant}-${var.environment}-${local.normalized_shard}")
  storage_account_name         = substr("st${local.normalized_tenant}${local.normalized_shard}${local.unique_suffix}", 0, 24)
  key_vault_name               = substr("kv-${local.normalized_tenant}-${local.normalized_shard}-${local.unique_suffix}", 0, 24)
  identity_name                = substr("id-${local.normalized_tenant}-${local.normalized_shard}", 0, 24)
}

module "resource_group" {
  source = "../resource-group"

  name     = local.resolved_resource_group_name
  location = var.location
  tags     = var.tags
}

module "key_vault" {
  source = "../key-vault"

  resource_group_name           = module.resource_group.name
  name                          = local.key_vault_name
  location                      = var.location
  tags                          = var.tags
  public_network_access_enabled = false
}

resource "azurerm_storage_account" "this" {
  name                            = local.storage_account_name
  resource_group_name             = module.resource_group.name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = var.storage_account_replication_type
  account_kind                    = "StorageV2"
  allow_nested_items_to_be_public = false
  min_tls_version                 = "TLS1_2"
  shared_access_key_enabled       = false
  tags                            = var.tags
}

resource "azurerm_storage_container" "tenant" {
  name                  = "tenant-data"
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = "private"
}

resource "azurerm_user_assigned_identity" "this" {
  name                = local.identity_name
  resource_group_name = module.resource_group.name
  location            = var.location
  tags                = var.tags
}
