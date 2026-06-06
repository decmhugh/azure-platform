output "resource_group_name" {
  value = module.resource_group.name
}

output "resource_group_id" {
  value = module.resource_group.id
}

output "storage_account_name" {
  value = azurerm_storage_account.this.name
}

output "key_vault_id" {
  value = module.key_vault.key_vault_id
}

output "user_assigned_identity_id" {
  value = azurerm_user_assigned_identity.this.id
}
