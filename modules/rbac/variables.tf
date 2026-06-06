variable "assignments" {
  description = "Role assignments to create."
  type = list(object({
    scope                = string
    role_definition_name = string
    principal_id         = string
    principal_type       = optional(string)
    condition            = optional(string)
    condition_version    = optional(string)
  }))
  default = []
}
