variable "assignments" {
  description = "Management group policy assignments keyed by logical name."
  type = map(object({
    scope                = string
    display_name         = string
    policy_definition_id = string
    description          = optional(string, "")
    enforcement_mode     = optional(string, "Default")
    parameters           = optional(map(any), {})
  }))
  default = {}
}
