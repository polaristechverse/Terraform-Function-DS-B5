resource "aws_ebs_volume" "demofucntionvolume" {
  count             = var.env == "Dev" ? 2 : 3
  size              = 2
  availability_zone = element(var.az, count.index)
  type              = "gp3"
  tags = {
    Name = "${var.vpc_name}-Storage-${count.index + 1}"
    env  = var.env
  }
}
