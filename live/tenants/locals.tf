locals {
  registry = yamldecode(file(var.tenant_registry_path))

  tenants_for_shard = {
    for tenant_key, tenant in local.registry.tenants : tenant_key => tenant
    if tenant.shard_id == var.shard_id
  }
}
