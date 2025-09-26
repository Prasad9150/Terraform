resource "aws_instance" "demoec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.demo-sg.id, aws_security_group.demo-sg2.id]
  subnet_id              = aws_subnet.public-subnet-01.id

  tags = var.tags

}

resource "aws_instance" "example-ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [data.aws_security_group.manual.id]
  iam_instance_profile   = data.aws_iam_role.example.name

  tags = var.tags

}

data "aws_iam_role" "example" {
  name = "Test-tf"
}





