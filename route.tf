resource "aws_route_table" "demofucntionpublicrtb" {
  vpc_id = aws_vpc.demofucntionvpc.id
  tags = {
    "Name" = "${var.vpc_name}-PublicRTB"
  }
  route {
    gateway_id = aws_internet_gateway.demofucntionigw.id
    cidr_block = "0.0.0.0/0"
  }
}
resource "aws_route_table_association" "PublicSubnetAssociate" {
  count          = length(var.Public_subnet_cidr)
  route_table_id = aws_route_table.demofucntionpublicrtb.id
  subnet_id      = element(aws_subnet.demofunctionPublicSubnet.*.id, count.index)
}

resource "aws_route_table" "demofucntionprivatertb" {
  vpc_id = aws_vpc.demofucntionvpc.id
  tags = {
    "Name" = "${var.vpc_name}-PrivateRTB"
  }

}
resource "aws_route_table_association" "PrivateSubnetAssociate" {
  count          = length(var.Public_subnet_cidr)
  route_table_id = aws_route_table.demofucntionprivatertb.id
  subnet_id      = element(aws_subnet.demofunctionPrivateSubnet.*.id, count.index)
}
