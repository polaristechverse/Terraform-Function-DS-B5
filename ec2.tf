resource "aws_instance" "PublicEc2" {
  count                  = var.env == "Dev" ? 2 : 3
  ami                    = lookup(var.ami, var.region)
  key_name               = lookup(var.key, var.region)
  instance_type          = var.type
  subnet_id              = element(aws_subnet.demofunctionPublicSubnet.*.id, count.index)
  vpc_security_group_ids = [aws_security_group.demofunctionSecurity.id]
  tags = {
    "Name" = "${var.vpc_name}-Web-Server-${count.index + 1}"
    Env    = var.env
  }
  user_data = <<EOF
#!/bin/bash
apt update -y
apt install nginx -y
service nginx start
echo "*************************************************************" 
echo "<h1><center>Web-Server-${count.index + 1}</center></h1>" >> /var/www/html/index.nginx-debian.html
EOF
}
