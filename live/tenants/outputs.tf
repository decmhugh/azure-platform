output "tenant_resource_groups" {
  value = {
    for tenant_key, module_instance in module.tenant_resources : tenant_key => module_instance.resource_group_name
  }
}
