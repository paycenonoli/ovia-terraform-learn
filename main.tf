provider "aws" {
  region = "us-east-2"
}

variable "subnet1_cidr_block" {
  description = "Subnet CIDR Block"
  default = "10.0.10.0/24"
  type = string
}

variable "dev_vpc_cidr_block" {
  description = "VPC CIDR Block"
  default = "10.0.0.0/16"
  type = string
}

resource "aws_vpc" "dev-vpc" {
    cidr_block = var.dev_vpc_cidr_block
    tags = {
      Name: "development"
      vpc_env: "dev"
    }
}

resource "aws_subnet" "dev-subnet-1" {
    vpc_id = aws_vpc.dev-vpc.id
    cidr_block = var.subnet1_cidr_block
    availability_zone = "us-east-2a"
    tags = {
      Name: "subnet-dev-1"
    }
}

data "aws_vpc" "existing-vpc" {
  default = true
}

output "dev-vpc-id" {
  value = aws_vpc.dev-vpc.id
}

output "dev-subnet-1-id" {
  value = aws_subnet.dev-subnet-1.id
}
