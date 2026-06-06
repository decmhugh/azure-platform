variable "resource_group_name" {
  description = "Resource group for monitoring resources."
  type        = string
}

variable "location" {
  description = "Azure region for monitoring resources."
  type        = string
}

variable "workspace_name" {
  description = "Log Analytics workspace name."
  type        = string
}

variable "sku" {
  description = "Log Analytics SKU."
  type        = string
  default     = "PerGB2018"
}

variable "retention_in_days" {
  description = "Retention period in days."
  type        = number
  default     = 90
}

variable "tags" {
  description = "Tags for the workspace."
  type        = map(string)
  default     = {}
}

variable "email_receivers" {
  description = "Email receivers for the optional action group."
  type        = list(string)
  default     = []
}
