locals {
  security_configuration = {
    public_ingress_enabled = false
    ssh_access_enabled     = false
  }
}


# Security group for application infrastructure
resource "aws_security_group" "application" {
  name        = "${local.project_name}-application-sg"
  description = "Security group for cloud automation project"
  vpc_id      = aws_vpc.main.id

  # No inbound access by default.
  # Application ingress rules will be added deliberately later.

  egress {
    description = "Allow HTTPS outbound traffic"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${local.project_name}-application-sg"
    Environment = local.environment
    Project     = local.project_name
  }
}
