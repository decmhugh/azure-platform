output "subscription_alias_id" {
  value = try(azapi_resource.subscription_alias[0].id, null)
}

output "subscription_id" {
  value = var.subscription_id
}
