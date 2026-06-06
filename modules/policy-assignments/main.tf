resource "azurerm_management_group_policy_assignment" "this" {
  for_each = var.assignments

  name                 = replace(lower(each.value.display_name), " ", "-")
  display_name         = each.value.display_name
  management_group_id  = each.value.scope
  policy_definition_id = each.value.policy_definition_id
  description          = each.value.description
  parameters           = length(each.value.parameters) > 0 ? jsonencode(each.value.parameters) : null
}
