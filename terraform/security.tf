
locals {
  security_configuration = {
    public_ingress_enabled = false
    ssh_access_enabled     = false
  }
}

output "security_configuration" {
  description = "Initial security configuration"
  value       = local.security_configuration
}
