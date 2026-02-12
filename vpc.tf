resource "aws_vpc" "demofucntionvpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
  }
}

resource "aws_internet_gateway" "demofucntionigw" {
  vpc_id = aws_vpc.demofucntionvpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}