resource "azurerm_log_analytics_workspace" "this" {
  name                = var.workspace_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku
  retention_in_days   = var.retention_in_days
  tags                = var.tags
}

resource "azurerm_monitor_action_group" "this" {
  count               = length(var.email_receivers) > 0 ? 1 : 0
  name                = replace(lower(var.workspace_name), "_", "-")
  resource_group_name = var.resource_group_name
  short_name          = substr(replace(lower(var.workspace_name), "-", ""), 0, 12)

  dynamic "email_receiver" {
    for_each = toset(var.email_receivers)
    content {
      name          = replace(email_receiver.value, "@", "-")
      email_address = email_receiver.value
    }
  }
}
