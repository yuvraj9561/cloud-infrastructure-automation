output "project_name" {
  description = "Project name"
  value       = local.project_name
}

output "environment" {
  description = "Deployment environment"
  value       = local.environment
}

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

output "security_configuration" {
  description = "Initial security configuration"
  value       = local.security_configuration
}

output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = aws_subnet.private.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "application_security_group_id" {
  description = "ID of the application security group"
  value       = aws_security_group.application.id
}
