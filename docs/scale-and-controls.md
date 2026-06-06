# Scale, Limits, and Controls

## Azure Limits and Quotas

Plan around the following practical constraints:

- A single subscription should not be treated as the unit of tenant isolation for all tenants.
- Keep resource group and subscription counts organized by shard.
- Use management group policy inheritance instead of duplicating policy assignments everywhere.
- Monitor regional quotas for networking, public IPs, private endpoints, and compute SKUs.
- Validate service-specific limits before adding new tenant classes.

## Naming Conventions

Use deterministic naming that encodes purpose, environment, and shard:

- Management groups: `mg-<domain>`.
- Subscriptions: `sub-<purpose>-<shard>`.
- Resource groups: `rg-<tenant>-<env>-<shard>`.
- Key Vault: `kv<tenant><shard><env>` with Azure naming rules applied.
- Storage accounts: lowercase alphanumeric only, ideally `st<tenant><shard><env>`.
- Log Analytics workspaces: `law-<platform>-<region>-<env>`.

Keep names short enough to fit Azure limits and long enough to remain stable.

## Cost Controls

Apply these controls from day one:

- Budgets at subscription and shard level.
- Mandatory tags for owner, cost center, tenant, environment, and data classification.
- SKU allow lists for tenant templates.
- Policy to deny public access where not needed.
- Scheduled alerts for spend anomalies.
- Retention tuning on logs and diagnostics.

## Safe Scaling Practices

- Keep platform services centralized and tenant workloads shard-based.
- Use separate Terraform states for platform and each shard.
- Limit each apply to one shard or one platform scope.
- Add tenants through pull requests and approval gates.
- Re-home a tenant to a dedicated subscription only through an explicit move workflow.

## Operational Guardrails

- Use Azure Policy to enforce baseline compliance.
- Use RBAC groups, not direct user assignment, for day-to-day access.
- Store secrets only in Key Vault and avoid hardcoding credentials in tenant configs.
- Prefer private endpoints and shared DNS patterns for tenant data access.
- Keep diagnostics on by default for shared and tenant-shard resources.
