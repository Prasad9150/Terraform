resource "aws_security_group" "demo-sg" {
  name        = var.security_group_name
  description = "Allow SG inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.demo-vpc.id
  ingress {
    description = "allow SSH access"
    from_port   = var.port
    to_port     = var.port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "tf-sg"
  }
}

resource "aws_security_group" "demo-sg2" {
  name        = var.security_group_name_2
  description = "Allow SG inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.demo-vpc.id
  ingress {
    description = "allow SSH access"
    from_port   = var.port
    to_port     = var.port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "tf-sg2"
  }
}

data "aws_security_group" "manual" {
  id = "sg-065ce3df7d1338b9e"
}