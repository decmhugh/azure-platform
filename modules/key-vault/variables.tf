variable "resource_group_name" {
  description = "Resource group name for the vault."
  type        = string
}

variable "name" {
  description = "Key Vault name."
  type        = string
}

variable "location" {
  description = "Azure region for the vault."
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID. When omitted, the current tenant is used."
  type        = string
  default     = null
}

variable "sku_name" {
  description = "Key Vault SKU."
  type        = string
  default     = "standard"
}

variable "purge_protection_enabled" {
  description = "Enable purge protection."
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "Soft delete retention in days."
  type        = number
  default     = 90
}

variable "public_network_access_enabled" {
  description = "Whether public network access is enabled."
  type        = bool
  default     = false
}

variable "network_acls_default_action" {
  description = "Default network ACL action."
  type        = string
  default     = "Deny"
}

variable "network_acls_bypass" {
  description = "Network ACL bypass mode."
  type        = string
  default     = "AzureServices"
}

variable "ip_rules" {
  description = "Allowed public IP ranges."
  type        = list(string)
  default     = []
}

variable "virtual_network_subnet_ids" {
  description = "Allowed subnet IDs."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags for the vault."
  type        = map(string)
  default     = {}
}
