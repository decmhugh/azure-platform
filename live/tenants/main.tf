module "tenant_resources" {
  for_each = local.tenants_for_shard

  source = "../../modules/tenant-resources"

  tenant_name                = each.value.display_name
  tenant_code                = each.value.tenant_code
  environment                = var.environment
  shard_code                 = var.shard_id
  location                   = coalesce(try(each.value.preferred_region, null), var.location)
  resource_group_name        = "rg-${each.value.tenant_code}-${var.environment}-${var.shard_id}"
  log_analytics_workspace_id = var.log_analytics_workspace_id
  tags = merge(
    var.common_tags,
    try(each.value.tags, {}),
    {
      tenant      = each.value.tenant_code
      shard       = var.shard_id
      environment = var.environment
      isolation   = try(each.value.isolation_mode, "shared")
      cost_center = try(each.value.cost_center, "unknown")
    }
  )
}
