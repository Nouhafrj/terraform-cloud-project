resource "aws_lb" "main" {
  name               = "terraform-dev-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    module.security.alb_security_group_id
  ]

  subnets = module.network.public_subnet_ids

  tags = {
    Name        = "terraform-dev-alb"
    Project     = "terraform-cloud-project"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
resource "aws_lb_target_group" "app" {
  name     = "terraform-dev-app-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = module.network.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name        = "terraform-dev-app-tg"
    Project     = "terraform-cloud-project"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}