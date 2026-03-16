resource "aws_lb" "app_alb" {

  name = "app-alb"

  load_balancer_type = "application"

  subnets = [
    var.subnet1,
    var.subnet2
  ]

  security_groups = [var.alb_sg]

}

resource "aws_lb_target_group" "app_tg" {

  name = "app-target-group"

  port = 80

  protocol = "HTTP"

  vpc_id = var.vpc_id

}

resource "aws_lb_target_group_attachment" "attach" {

  count = length(var.instance_ids)

  target_group_arn = aws_lb_target_group.app_tg.arn

  target_id = var.instance_ids[count.index]

  port = 80

}

resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.app_alb.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.app_tg.arn

  }

}