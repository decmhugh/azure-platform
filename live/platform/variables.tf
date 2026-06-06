variable "root_management_group_id" {
  description = "The existing Azure root or tenant landing management group ID that will host the platform hierarchy."
  type        = string
}

variable "root_management_group_name" {
  description = "The name of the existing root management group."
  type        = string
  default     = "Tenant Root Group"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region for shared platform resources."
  type        = string
  default     = "eastus"
}

variable "common_tags" {
  description = "Common tags applied to platform resources."
  type        = map(string)
  default     = {}
}

variable "tenant_shard_groups" {
  description = "Shard management groups under the tenant branch."
  type        = map(object({ display_name = string }))
  default = {
    shard-a = {
      display_name = "Tenant Shard A"
    }
    shard-b = {
      display_name = "Tenant Shard B"
    }
    dedicated = {
      display_name = "Dedicated Tenants"
    }
  }
}

variable "shared_platform_network" {
  description = "Shared platform hub network configuration."
  type = object({
    vnet_name     = string
    address_space = list(string)
    subnets       = map(object({ address_prefixes = list(string) }))
  })
  default = {
    vnet_name     = "vnet-platform-hub"
    address_space = ["10.0.0.0/16"]
    subnets = {
      platform = {
        address_prefixes = ["10.0.1.0/24"]
      }
      private_endpoints = {
        address_prefixes = ["10.0.2.0/24"]
      }
    }
  }
}

variable "policy_assignments" {
  description = "Optional management-group policy assignments keyed by name."
  type        = any
  default     = {}
}

variable "role_assignments" {
  description = "Optional RBAC role assignments keyed by name."
  type        = any
  default     = {}
}

variable "log_analytics_retention_days" {
  description = "Retention for the central Log Analytics workspace."
  type        = number
  default     = 90
}

variable "monitoring_email_receivers" {
  description = "Optional email receivers for the platform action group."
  type        = list(string)
  default     = []
}
