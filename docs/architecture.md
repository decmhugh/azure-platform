# Architecture

## Goals

The platform is designed for a multi-tenant SaaS workload on Azure with these goals:

- Support up to 2,000 tenants.
- Avoid a one-subscription-per-tenant assumption.
- Keep shared services centralized.
- Provide logical isolation for every tenant at minimum.
- Allow some tenants to move into dedicated subscriptions later.
- Use Azure Landing Zone principles and Infrastructure as Code.

## Recommended Azure Topology

```mermaid
flowchart TB
  Root[Azure Tenant Root Management Group]
  PlatformMG[Platform]
  ConnectivityMG[Connectivity]
  IdentityMG[Identity]
  LandingZonesMG[Landing Zones]
  SandboxMG[Sandbox]
  TenantMG[Tenant Shards]

  Root --> PlatformMG
  Root --> ConnectivityMG
  Root --> IdentityMG
  Root --> LandingZonesMG
  Root --> SandboxMG
  Root --> TenantMG

  PlatformSub[Platform Subscription]
  ConnectivitySub[Connectivity Subscription]
  IdentitySub[Identity Subscription]
  SharedSub[Shared Services Subscription]
  ShardA[Tenant Shard Subscription A]
  ShardB[Tenant Shard Subscription B]
  DedicatedSub[Dedicated Tenant Subscription]

  PlatformMG --> PlatformSub
  ConnectivityMG --> ConnectivitySub
  IdentityMG --> IdentitySub
  LandingZonesMG --> SharedSub
  TenantMG --> ShardA
  TenantMG --> ShardB
  TenantMG --> DedicatedSub
```

## Core Design

### Management groups

Use the Azure Landing Zone hierarchy as the control plane boundary. Apply policy, RBAC, and platform guardrails as high in the tree as possible. Keep tenant workloads below the landing zone or tenant-shard branches.

### Subscriptions

Use a small number of shared subscriptions:

- Platform subscription for governance, automation, and core tooling.
- Connectivity subscription for shared network services.
- Identity subscription for identity-related platform components.
- Shared services subscription for centralized runtime dependencies.
- A pool of tenant shard subscriptions for the majority of tenants.
- Dedicated subscriptions only for tenants with stronger isolation needs.

### Tenant isolation model

Default isolation is logical and subscription-sharded rather than per-tenant. The tenant resource group, naming, tagging, access, and private networking provide the baseline isolation. Dedicated subscriptions are reserved for specific cases such as regulatory separation, large consumption spikes, or custom networking requirements.

### Governance

Apply policy at management group scope for:

- Allowed regions.
- Tag enforcement.
- Private endpoint and public access rules.
- Diagnostic settings.
- SKU restrictions.
- Resource provider restrictions where practical.

### Monitoring

Centralize logs and metrics in shared Log Analytics workspaces. Use diagnostic settings on platform resources and tenant-shard resources. Add action groups and alert rules later without changing the module boundaries.

### Automation

The onboarding flow is registry-driven:

1. Add tenant metadata to the registry.
2. Classify the tenant into a shard or dedicated subscription.
3. Create or associate the subscription.
4. Deploy tenant resources by shard.
5. Add governance and monitoring automatically through policy and diagnostics.

## Terraform Layering

### `live/platform`

Provisions the landing zone and shared platform services.

### `live/tenants`

Deploys tenant resources into one shard or dedicated subscription at a time.

### `modules/*`

Reusable building blocks for management groups, subscriptions, resource groups, policy, RBAC, networking, Key Vault, monitoring, and tenant resources.

## First-Phase Tenant Pattern

The first implementation should keep tenant state bounded by shard:

- One Terraform state per platform stack.
- One Terraform state per tenant shard subscription.
- A registry file as the source of truth for tenant placement.
- PR-based onboarding and move workflows.

This keeps blast radius small and makes scaling to 2,000 tenants operationally manageable.
