output "public_subnet_Id" {
  value = aws_subnet.demofunctionPublicSubnet.*.id
}
output "public_subnet_Id_1" {
  value = aws_subnet.demofunctionPublicSubnet.0.id
}

output "Private_subnet_cidr" {
  value = aws_subnet.demofunctionPrivateSubnet.*.id
}
