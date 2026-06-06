resource "azapi_resource" "subscription_alias" {
  count     = var.create_alias ? 1 : 0
  type      = "Microsoft.Subscription/aliases@2021-10-01"
  name      = var.alias_name
  parent_id = "/"

  body = jsonencode({
    properties = {
      billingScope = var.billing_scope
      displayName  = var.display_name
      workload     = var.workload
    }
  })
}

resource "azurerm_management_group_subscription_association" "subscription" {
  count = var.target_management_group_id != null && var.subscription_id != null ? 1 : 0

  management_group_id = var.target_management_group_id
  subscription_id     = var.subscription_id
}
