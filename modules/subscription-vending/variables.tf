variable "alias_name" {
  description = "Name of the subscription alias when vending a new subscription."
  type        = string
  default     = "tenant-subscription"
}

variable "billing_scope" {
  description = "Billing scope used when vending a new subscription."
  type        = string
  default     = null
}

variable "display_name" {
  description = "Display name for the subscription."
  type        = string
  default     = null
}

variable "workload" {
  description = "Azure subscription workload type."
  type        = string
  default     = "Production"
}

variable "target_management_group_id" {
  description = "Optional management group ID for subscription association."
  type        = string
  default     = null
}

variable "subscription_id" {
  description = "Existing subscription ID to associate."
  type        = string
  default     = null
}

variable "create_alias" {
  description = "Create a new subscription alias when true."
  type        = bool
  default     = false
}
