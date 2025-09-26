resource "aws_vpc" "demo-vpc" {
  cidr_block = "51.1.0.0/16"

  tags = {
    Name = "tf-vpc"
  }
}

resource "aws_subnet" "public-subnet-01" {
  vpc_id                  = aws_vpc.demo-vpc.id
  cidr_block              = "51.1.1.0/24"
  map_public_ip_on_launch = var.map_public_ip
  availability_zone       = "us-east-1a"

  tags = {
    Name = "tf-pub-subnet-01"
  }
}

resource "aws_subnet" "public-subnet-02" {
  vpc_id                  = aws_vpc.demo-vpc.id
  cidr_block              = "51.1.2.0/24"
  map_public_ip_on_launch = "true"
  availability_zone       = "us-east-1b"

  tags = {
    Name = "tf-pub-subnet-02"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.demo-vpc.id

  tags = {
    Name = "tf-igw"
  }
}

resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.demo-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "tf-pub-rt"
  }
}

resource "aws_route_table_association" "pub-rta-01" {
  subnet_id      = aws_subnet.public-subnet-01.id
  route_table_id = aws_route_table.public-rt.id
}

resource "aws_route_table_association" "pub-rta-02" {
  subnet_id      = aws_subnet.public-subnet-02.id
  route_table_id = aws_route_table.public-rt.id
}