locals {
  vpc_id              = aws_vpc.vpc.id
  public_subnet       = "${var.docker_image.repository_name}-public-subnet"
  security_group_name = "${var.docker_image.repository_name}-security_group"
  public_rt_id        = aws_route_table.public_rt.id
  public_subnet_1_id  = aws_subnet.public_subnet_1.id
  public_subnet_2_id  = aws_subnet.public_subnet_2.id
}

resource "aws_vpc" "vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "${var.docker_image.repository_name}-vpc"
    Description = "VPC for ${var.docker_image.repository_name}"
  }
}

resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = local.vpc_id

  tags = {
    Name        = "${var.docker_image.repository_name}-igw"
    Description = "Internet Gateway for ${var.docker_image.repository_name}"
  }
}

resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = local.vpc_id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = var.available_availability_zones_names[0]
  map_public_ip_on_launch = true

  tags = {
    Name        = "${local.public_subnet}-1"
    Description = "Public subnet 1 for ${var.docker_image.repository_name}"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = local.vpc_id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = var.available_availability_zones_names[1]
  map_public_ip_on_launch = true

  tags = {
    Name        = "${local.public_subnet}-2"
    Description = "Public subnet 2 for ${var.docker_image.repository_name}"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = local.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.internet_gateway.id
  }
  tags = {
    Name        = "${var.docker_image.repository_name}-rt"
    Description = "Public route table for ${var.docker_image.repository_name}"
  }

}

resource "aws_route_table_association" "public_rta_1" {
  subnet_id      = local.public_subnet_1_id
  route_table_id = local.public_rt_id
}

resource "aws_route_table_association" "public_rta_2" {
  subnet_id      = local.public_subnet_2_id
  route_table_id = local.public_rt_id
}

resource "aws_security_group" "security_group" {
  name        = local.security_group_name
  description = "Security group for ECS tasks in ${var.docker_image.repository_name}"
  vpc_id      = local.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = local.security_group_name }
}

resource "aws_subnet" "private_subnet_1" {
  vpc_id            = local.vpc_id
  cidr_block        = "10.0.3.0/24"
  availability_zone = var.available_availability_zones_names[0]

  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.docker_image.repository_name}-private-subnet-1"
    Description = "Private subnet 1 for ${var.docker_image.repository_name}"
  }
}

resource "aws_subnet" "private_subnet_2" {
  vpc_id            = local.vpc_id
  cidr_block        = "10.0.4.0/24"
  availability_zone = var.available_availability_zones_names[1]

  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.docker_image.repository_name}-private-subnet-2"
    Description = "Private subnet 2 for ${var.docker_image.repository_name}"
  }
}


resource "aws_eip" "nat" {
  domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_subnet_1.id

  depends_on = [
    aws_internet_gateway.internet_gateway
  ]
}

resource "aws_route_table" "private_rt" {
  vpc_id = local.vpc_id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }
}

resource "aws_route_table_association" "private_1" {
  subnet_id      = aws_subnet.private_subnet_1.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_2" {
  subnet_id      = aws_subnet.private_subnet_2.id
  route_table_id = aws_route_table.private_rt.id
}
