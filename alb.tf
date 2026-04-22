resource "aws_lb" "app_lb" {
  name               = "app-alb"
  load_balancer_type = "application"

  subnets = [
    "subnet-0e03eeca8a3cbab8b",
    "subnet-0b35f21883b18cdc6"
  ]

  security_groups = [aws_security_group.alb_sg.id]
}
resource "aws_lb_target_group" "app_tg" {
  name     = "app-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.existing.id
}
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app_tg.arn
  }
}