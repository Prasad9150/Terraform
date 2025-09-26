variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "ami_id" {
  type    = string
  default = "ami-00ca32bbc84273381"
}

variable "tags" {
  type = map(string)
  default = {
    Name        = "tf-webserver"
    Environment = "dev"
    Project     = "Omega"
    Application = "Omega-App"
  }
}

variable "security_group_name" {
  type    = string
  default = "tf-sg"
}

variable "security_group_name_2" {
  type    = string
  default = "tf-sg2"
}

variable "vpc_id" {
  type    = string
  default = "aws_vpc.demo-vpc.id"
}

variable "map_public_ip" {
  type    = bool
  default = "true"
}

variable "port" {
  type    = number
  default = "22"
}

# variable "buckets"{
#   type = list(object())
# }

