
# Discover available Availability Zones in the selected region


# Custom VPC
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${local.project_name}-vpc"
    Environment = local.environment
    Project     = local.project_name
  }
}

# Public subnet - Availability Zone 1
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone_id    = "apse2-az1"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${local.project_name}-public-subnet"
    Environment = local.environment
    Project     = local.project_name
    Type        = "Public"
  }
}

# Private subnet - Availability Zone 2
resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone_id    = "apse2-az3"
  map_public_ip_on_launch = false

  tags = {
    Name        = "${local.project_name}-private-subnet"
    Environment = local.environment
    Project     = local.project_name
    Type        = "Private"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "${local.project_name}-igw"
    Project = local.project_name
  }
}

# Public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name    = "${local.project_name}-public-rt"
    Project = local.project_name
  }
}

# Associate public subnet with public route table
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# Private route table - no internet route
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "${local.project_name}-private-rt"
    Project = local.project_name
  }
}

# Associate private subnet with private route table
resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}


# Restrict the default security group of the project VPC
resource "aws_default_security_group" "main" {
  vpc_id = aws_vpc.main.id

  ingress = []
  egress  = []

  tags = {
    Name    = "${local.project_name}-default-sg"
    Project = local.project_name
  }
}
