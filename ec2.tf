resource "aws_launch_template" "app_lt_lt" {
  name_prefix   = "app-lt-lt"
  image_id      = "ami-0c55b159cbfafe1f0" # replace per region
  instance_type = var.instance_type

  user_data = filebase64("user-data.sh")

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
}