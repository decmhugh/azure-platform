data "azurerm_management_group" "parent" {
  name = var.root_management_group_name
}

resource "azurerm_management_group" "platform" {
  display_name               = var.platform_display_name
  name                       = var.platform_name
  parent_management_group_id = data.azurerm_management_group.parent.id
}

resource "azurerm_management_group" "connectivity" {
  display_name               = var.connectivity_display_name
  name                       = var.connectivity_name
  parent_management_group_id = data.azurerm_management_group.parent.id
}

resource "azurerm_management_group" "identity" {
  display_name               = var.identity_display_name
  name                       = var.identity_name
  parent_management_group_id = data.azurerm_management_group.parent.id
}

resource "azurerm_management_group" "landing_zones" {
  display_name               = var.landing_zones_display_name
  name                       = var.landing_zones_name
  parent_management_group_id = data.azurerm_management_group.parent.id
}

resource "azurerm_management_group" "sandbox" {
  display_name               = var.sandbox_display_name
  name                       = var.sandbox_name
  parent_management_group_id = data.azurerm_management_group.parent.id
}

resource "azurerm_management_group" "tenant_root" {
  display_name               = var.tenant_root_display_name
  name                       = var.tenant_root_name
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

resource "azurerm_management_group" "tenant_shards" {
  for_each = var.tenant_shard_groups

  display_name               = each.value.display_name
  name                       = each.key
  parent_management_group_id = azurerm_management_group.tenant_root.id
}
