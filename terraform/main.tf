
locals {
  project_name = "cloud-infrastructure-automation"
  environment  = var.environment
}

output "project_name" {
  description = "Project name"
  value       = local.project_name
}

output "environment" {
  description = "Deployment environment"
  value       = local.environment
}
