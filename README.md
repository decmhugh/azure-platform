# Azure Multi-Tenant SaaS Platform

This repository provides a production-oriented Terraform scaffold for an Azure landing zone that supports a multi-tenant SaaS platform with shared services, tenant-sharded subscriptions, and optional dedicated subscriptions for higher-isolation tenants.

## What This Repo Covers

- Management group hierarchy aligned to Azure Landing Zone principles.
- Subscription vending and subscription association patterns.
- Shared platform services for networking, monitoring, identity, and security.
- Tenant-specific resource stamping driven by a tenant registry file.
- Policy, RBAC, Key Vault, and Log Analytics modules.
- GitHub Actions deployment pipeline.

## Recommended Operating Model

- Use a central platform subscription for shared services, governance, and observability.
- Use a small set of tenant shard subscriptions rather than one subscription per tenant.
- Keep up to 2,000 tenants distributed across shards.
- Move only regulated or unusually noisy tenants into dedicated subscriptions.
- Treat tenant onboarding as code: update the registry, open a PR, approve, and let the pipeline apply the change.

## Repository Layout

- `docs/architecture.md` - architecture, scaling model, and operating guidance.
- `docs/scale-and-controls.md` - limits, quotas, naming, and cost controls.
- `tenant-registry/tenants.yaml.example` - sample onboarding registry.
- `live/platform` - platform and governance stack.
- `live/tenants` - tenant-shard stack for tenant resources.
- `modules/*` - reusable Terraform modules.
- `.github/workflows/deploy-platform.yml` - CI/CD pipeline.

## Deployment Flow

1. Bootstrap the backend state storage and provider credentials.
2. Deploy management groups, policy, RBAC, monitoring, and shared networking.
3. Register tenants in the tenant registry.
4. Deploy tenant-shard stacks for each shard subscription.
5. When a tenant needs stronger isolation, move it to a dedicated subscription and re-run the tenant stack against that subscription.

## Terraform Entrypoints

- `live/platform` manages the landing zone and shared platform foundation.
- `live/tenants` manages tenant-specific resources inside a shard or dedicated subscription.

## First Implementation Scope

The first implementation in this repo is intentionally modular:

- Governance is applied at management group scope.
- Shared services are centralized.
- Tenant resources are stamped from a registry.
- Subscription vending is modeled as a reusable module so the platform can grow into full automation.

For deeper design rationale and scale guidance, see the docs.
