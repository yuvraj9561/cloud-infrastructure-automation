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

output "ec2_instance_id" {
  description = "ID of the EC2 application instance"
  value       = aws_instance.application.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.application.public_ip
}

output "ec2_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.application.private_ip
}

output "ec2_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.application.public_dns
}

output "ec2_ssm_role_name" {
  description = "IAM role attached to the EC2 instance for Systems Manager"
  value       = aws_iam_role.ec2_ssm.name
}