# Reserved for future Terraform input variables.
# (Las variables están definidas en variables.tf y se referencian aquí)

# VPC resources will be defined here when network infrastructure is implemented.
resource "aws_vpc" "muyu" {
  cidr_block = var.vpc_cidr
}

# Public subnet resources will be added here for internet-facing components.
resource "aws_subnet" "public-subnet-1" {
  vpc_id     = aws_vpc.muyu.id
  cidr_block = var.public_subnet_cidrs[0]
}

resource "aws_subnet" "public-subnet-2" {
  vpc_id     = aws_vpc.muyu.id
  cidr_block = var.public_subnet_cidrs[1]
}

# Private subnet resources will be added here for internal components.
resource "aws_subnet" "private-subnet-1" {
  vpc_id     = aws_vpc.muyu.id
  cidr_block = var.private_subnet_cidrs[0]
}

resource "aws_subnet" "private-subnet-2" {
  vpc_id     = aws_vpc.muyu.id
  cidr_block = var.private_subnet_cidrs[1]
}

# Internet Gateway resources will be added here for public internet access.
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.muyu.id
}

resource "aws_eip" "nat_eip" {
  domain     = "vpc"          
  
}

# NAT Gateway resources will be added here for private subnet internet access.
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public-subnet-1.id
  depends_on    = [aws_internet_gateway.igw]
}

# Route Tables will be added here for public and private subnet routing.
resource "aws_route_table" "rt_public" {
  vpc_id = aws_vpc.muyu.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table" "rt_private" {
  vpc_id = aws_vpc.muyu.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }
}

# Route Table Associations will be added here to attach subnets to routes.
resource "aws_route_table_association" "public-subnet-1" {
  subnet_id      = aws_subnet.public-subnet-1.id
  route_table_id = aws_route_table.rt_public.id
}

resource "aws_route_table_association" "public-subnet-2" {
  subnet_id      = aws_subnet.public-subnet-2.id
  route_table_id = aws_route_table.rt_public.id
}

resource "aws_route_table_association" "private-subnet-1" {
  subnet_id      = aws_subnet.private-subnet-1.id
  route_table_id = aws_route_table.rt_private.id
}

resource "aws_route_table_association" "private-subnet-2" {
  subnet_id      = aws_subnet.private-subnet-2.id
  route_table_id = aws_route_table.rt_private.id
}
