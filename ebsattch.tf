resource "aws_volume_attachment" "demofucntionvolumeatt" {
  count       = var.env == "Dev" ? 2 : 3
  volume_id   = element(aws_ebs_volume.demofucntionvolume.*.id, count.index)
  instance_id = element(aws_instance.PublicEc2.*.id, count.index)
  device_name = "/dev/sdh"
}
