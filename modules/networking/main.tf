locals {
  merged_tag = "${var.environment}-${var.project}"
}

resource "aws_vpc" "main" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${local.merged_tag}-vpc"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
     Name = "${local.merged_tag}-igw"
  }
}

resource "aws_subnet" "public" {

  count = length(var.availability_zones)  
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "${local.merged_tag}-public-subnet-${count.index + 1}"
  }
}

resource "aws_subnet" "frontend" {

  count = length(var.availability_zones)  
  vpc_id     = aws_vpc.main.id
  cidr_block = var.frontend_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "${local.merged_tag}-frontend-subnet-${count.index + 1}"
  }
}

resource "aws_subnet" "backend" {

  count = length(var.availability_zones)  
  vpc_id     = aws_vpc.main.id
  cidr_block = var.backend_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "${local.merged_tag}-backend-subnet-${count.index + 1}"
  }
}

resource "aws_subnet" "database" {

  count = length(var.availability_zones)  
  vpc_id     = aws_vpc.main.id
  cidr_block = var.database_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "${local.merged_tag}-database-subnet-${count.index + 1}"
  }
}

resource "aws_eip" "nat_eip" {
  count = var.enable_nat_gateway ? var.single_nat_gateway? 1: length(var.availability_zones) : 0
  domain   = "vpc"

  tags = {
    Name = "${local.merged_tag}-nat-eip-${count.index + 1}"
  }

  depends_on = [aws_internet_gateway.gw]
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat_eip[count.index].id
  subnet_id     = aws_subnet.public[count.index].id

  tags = {
    Name = "${local.merged_tag}-nat-gateway-${count.index + 1}"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.gw, aws_eip.nat_eip]
}


resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "${local.merged_tag}-public-route-table"
  }
}

resource "aws_route_table_association" "public" {
  count          = length(var.availability_zones)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  count  = var.enable_nat_gateway ? length(var.availability_zones) : 0
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.merged_tag}-private-route-table-${count.index + 1}"
  }
}

resource "aws_route" "private_nat_route" {
  count                  = var.enable_nat_gateway ? length(var.availability_zones) : 0
  route_table_id         = aws_route_table.private[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.single_nat_gateway ? aws_nat_gateway.main[0].id : aws_nat_gateway.main[count.index].id
}

resource "aws_route_table_association" "frontend" {
  count          = length(var.availability_zones)
  subnet_id      = aws_subnet.frontend[count.index].id
  route_table_id = var.enable_nat_gateway ? aws_route_table.private[count.index].id : null
}


# Associate Backend Subnets with Backend Route Tables
resource "aws_route_table_association" "backend" {
  count          = length(var.availability_zones)
  subnet_id      = aws_subnet.backend[count.index].id
  route_table_id = var.enable_nat_gateway ? aws_route_table.private[count.index].id : null
}

# Route Table for Database Subnets (No internet access)
resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${local.merged_tag}-database-route-table"
  }
}

# Associate Database Subnets with Database Route Table
resource "aws_route_table_association" "database" {
  count          = length(var.availability_zones)
  subnet_id      = aws_subnet.database[count.index].id
  route_table_id = aws_route_table.database.id
}


