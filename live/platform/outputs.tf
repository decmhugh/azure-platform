output "management_group_ids" {
  value = module.management_groups.management_group_ids
}

output "shared_resource_group_name" {
  value = module.shared_resource_group.name
}

output "log_analytics_workspace_id" {
  value = module.monitoring.workspace_id
}

output "key_vault_id" {
  value = module.key_vault.id
}

output "virtual_network_id" {
  value = module.networking.virtual_network_id
}
