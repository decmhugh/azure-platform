locals {
  assignments = {
    for index, assignment in var.assignments : "${index}-${replace(lower(assignment.scope), "/", "-")}-${assignment.role_definition_name}" => assignment
  }
}

resource "azurerm_role_assignment" "this" {
  for_each = local.assignments

  name                 = uuidv5("00000000-0000-0000-0000-000000000000", jsonencode(each.value))
  scope                = each.value.scope
  role_definition_name = each.value.role_definition_name
  principal_id         = each.value.principal_id
  principal_type       = try(each.value.principal_type, null)
  condition            = try(each.value.condition, null)
  condition_version    = try(each.value.condition_version, null)
}
