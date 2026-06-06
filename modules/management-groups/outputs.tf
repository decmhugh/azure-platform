output "platform_management_group_id" {
  value = azurerm_management_group.platform.id
}

output "connectivity_management_group_id" {
  value = azurerm_management_group.connectivity.id
}

output "identity_management_group_id" {
  value = azurerm_management_group.identity.id
}

output "landing_zones_management_group_id" {
  value = azurerm_management_group.landing_zones.id
}

output "sandbox_management_group_id" {
  value = azurerm_management_group.sandbox.id
}

output "tenant_root_management_group_id" {
  value = azurerm_management_group.tenant_root.id
}

output "management_group_ids" {
  value = {
    platform      = azurerm_management_group.platform.id
    connectivity  = azurerm_management_group.connectivity.id
    identity      = azurerm_management_group.identity.id
    landing_zones = azurerm_management_group.landing_zones.id
    sandbox       = azurerm_management_group.sandbox.id
    tenant_root   = azurerm_management_group.tenant_root.id
  }
}
