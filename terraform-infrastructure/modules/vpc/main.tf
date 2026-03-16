resource "aws_vpc" "main" {

  cidr_block = var.vpc_cidr

  tags = {
    Name = "devops-vpc"
  }

}

resource "aws_subnet" "public" {

  vpc_id = aws_vpc.main.id
  cidr_block = var.public_subnet_cidr
  availability_zone = "us-east-2a"
  map_public_ip_on_launch = true

}

resource "aws_subnet" "public_2" {

  vpc_id = aws_vpc.main.id
  cidr_block = var.public_subnet_2_cidr
  availability_zone = "us-east-2b"
  map_public_ip_on_launch = true

}

resource "aws_subnet" "private" {

  vpc_id = aws_vpc.main.id
  cidr_block = var.private_subnet_cidr
  availability_zone = "us-east-2a"

}

resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.main.id

}

resource "aws_route_table" "public" {

  vpc_id = aws_vpc.main.id

  route {

    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id

  }

}

resource "aws_route_table_association" "public_assoc" {

  subnet_id = aws_subnet.public.id
  route_table_id = aws_route_table.public.id

}

resource "aws_route_table_association" "public_assoc2" {

  subnet_id = aws_subnet.public_2.id
  route_table_id = aws_route_table.public.id

}