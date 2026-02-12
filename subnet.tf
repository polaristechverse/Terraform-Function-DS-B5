resource "aws_subnet" "demofunctionPublicSubnet" {
  count                   = length(var.Public_subnet_cidr)
  vpc_id                  = aws_vpc.demofucntionvpc.id
  cidr_block              = element(var.Public_subnet_cidr, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PublicSubnet-${count.index + 1}"
  }
  lifecycle {
    create_before_destroy = true
    ignore_changes = [
      tags
    ]
  }
}

resource "aws_subnet" "demofunctionPrivateSubnet" {
  count                   = length(var.Private_subnet_cidr)
  vpc_id                  = aws_vpc.demofucntionvpc.id
  cidr_block              = element(var.Private_subnet_cidr, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PrivateSubnet-${count.index + 1}"
  }
}
