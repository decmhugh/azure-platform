locals {
  platform_tags = merge(
    {
      workload    = "platform"
      environment = var.environment
    },
    var.common_tags
  )
}
