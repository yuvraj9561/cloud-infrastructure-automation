
output "project_environment" {
  description = "Current project environment"
  value       = var.environment
}

output "aws_region" {
  description = "Configured AWS region"
  value       = var.aws_region
}

output "project_bucket_name" {
  description = "Configured S3 bucket name placeholder"
  value       = var.bucket_name
}
