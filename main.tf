##################################################################################
# PROVIDERS
##################################################################################

provider "aws" {
  region = var.aws_region
}

##################################################################################
# RESOURCES
##################################################################################

# NETWORKING #
resource "aws_vpc" "app" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_hostnames = var.vpc_enable_dns_hostnames
  tags                 = merge(local.common_tags, { Name = lower("${local.prefix}-vpc") })
}

resource "aws_internet_gateway" "app" {
  vpc_id = aws_vpc.app.id
  tags   = merge(local.common_tags, { Name = lower("${local.prefix}-igw") })
}

resource "aws_subnet" "public_subnet1" {
  cidr_block              = var.aws_subnet_public_subnet1_cidr_block
  vpc_id                  = aws_vpc.app.id
  map_public_ip_on_launch = var.public_subnet1_map_public_ip_on_launch
  tags                    = merge(local.common_tags, { Name = lower("${local.prefix}-public_subnet1") })
}

resource "aws_subnet" "private_subnet1" {
  cidr_block              = var.aws_subnet_private_subnet1_cidr_block
  vpc_id                  = aws_vpc.app.id
  map_public_ip_on_launch = var.private_subnet1_map_public_ip_on_launch
  tags                    = merge(local.common_tags, { Name = lower("${local.prefix}-private_subnet1") })
}

resource "aws_eip" "nat" {
  domain = "vpc"
  tags   = merge(local.common_tags, { Name = lower("${local.prefix}-nat-eip") })
}

resource "aws_nat_gateway" "app" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_subnet1.id

  tags = merge(local.common_tags, { Name = lower("${local.prefix}-nat-gw") })

  # Best practice: Ensures that  the Internet Gateway is created before the NAT Gateway
  depends_on = [aws_internet_gateway.app]
}

# ROUTING #
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.app.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.app.id
  }
  tags = merge(local.common_tags, { Name = lower("${local.prefix}-aws-public-rtb") })
}

resource "aws_route_table_association" "public_subnet1" {
  subnet_id      = aws_subnet.public_subnet1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.app.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.app.id
  }

  tags = merge(local.common_tags, { Name = lower("${local.prefix}-aws-private-rtb") })
}

resource "aws_route_table_association" "private_subnet1" {
  subnet_id      = aws_subnet.private_subnet1.id
  route_table_id = aws_route_table.private.id
}