provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "vpc_04" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-VPC"
  }
}

resource "aws_subnet" "public_subnet_04" {
  vpc_id                  = aws_vpc.vpc_04.id
  cidr_block              = "10.10.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-Public-Subnet"
  }
}
