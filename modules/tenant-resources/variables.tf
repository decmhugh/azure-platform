variable "tenant_code" {
  description = "Short tenant code used in Azure names."
  type        = string
}

variable "tenant_name" {
  description = "Display name for the tenant."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

variable "shard_code" {
  description = "Shard or dedicated-subscription code used for naming."
  type        = string
}

variable "location" {
  description = "Azure region for the tenant resources."
  type        = string
}

variable "resource_group_name" {
  description = "Optional explicit resource group name."
  type        = string
  default     = null
}

variable "storage_account_replication_type" {
  description = "Storage account replication type."
  type        = string
  default     = "LRS"
}

variable "log_analytics_workspace_id" {
  description = "Optional shared Log Analytics workspace ID."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags applied to tenant resources."
  type        = map(string)
  default     = {}
}
