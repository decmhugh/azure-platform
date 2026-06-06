variable "tenant_registry_path" {
  description = "Path to the tenant registry YAML file."
  type        = string
}

variable "shard_id" {
  description = "The shard identifier to deploy in this run."
  type        = string
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region for tenant resources."
  type        = string
  default     = "eastus"
}

variable "common_tags" {
  description = "Common tags applied to tenant resources."
  type        = map(string)
  default     = {}
}

variable "log_analytics_workspace_id" {
  description = "Central workspace ID for tenant diagnostics and Application Insights."
  type        = string
  default     = null
}
