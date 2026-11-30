
# IAM role for EC2 Systems Manager access
resource "aws_iam_role" "ec2_ssm" {
  name = "cloud-automation-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name        = "cloud-automation-ec2-ssm-role"
    Environment = local.environment
    Project     = local.project_name
  }
}

# Attach AWS managed SSM policy
resource "aws_iam_role_policy_attachment" "ec2_ssm" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Instance profile for EC2
resource "aws_iam_instance_profile" "ec2_ssm" {
  name = "cloud-automation-ec2-ssm-profile"
  role = aws_iam_role.ec2_ssm.name
}
