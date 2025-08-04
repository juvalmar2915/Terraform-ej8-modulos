resource "aws_vpc" "mikroways_vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    Name         = "mikroways-vpc"
    Organization = "Mikroways"
  }
}

resource "aws_subnet" "public_subnet_a" {
  vpc_id                  = aws_vpc.mikroways_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name         = "public-subnet-a"
    Organization = "Mikroways"
  }
}

resource "aws_subnet" "public_subnet_b" {
  vpc_id                  = aws_vpc.mikroways_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = true

  tags = {
    Name         = "public-subnet-b"
    Organization = "Mikroways"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.mikroways_vpc.id

  tags = {
    Name         = "mikroways-igw"
    Organization = "Mikroways"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.mikroways_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name         = "public-rt"
    Organization = "Mikroways"
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public_subnet_a.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.public_subnet_b.id
  route_table_id = aws_route_table.public_rt.id
}
