variable "root_management_group_name" {
  description = "Name of the existing root management group."
  type        = string
}

variable "platform_name" {
  type    = string
  default = "platform"
}

variable "connectivity_name" {
  type    = string
  default = "connectivity"
}

variable "identity_name" {
  type    = string
  default = "identity"
}

variable "landing_zones_name" {
  type    = string
  default = "landing-zones"
}

variable "sandbox_name" {
  type    = string
  default = "sandbox"
}

variable "tenant_root_name" {
  type    = string
  default = "tenant-shards"
}

variable "platform_display_name" {
  type    = string
  default = "Platform"
}

variable "connectivity_display_name" {
  type    = string
  default = "Connectivity"
}

variable "identity_display_name" {
  type    = string
  default = "Identity"
}

variable "landing_zones_display_name" {
  type    = string
  default = "Landing Zones"
}

variable "sandbox_display_name" {
  type    = string
  default = "Sandbox"
}

variable "tenant_root_display_name" {
  type    = string
  default = "Tenant Shards"
}

variable "tenant_shard_groups" {
  description = "Child management groups for tenant shards."
  type = map(object({
    display_name = string
  }))
  default = {}
}
