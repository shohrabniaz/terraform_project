## EC2 security groups for the EB instances. Only the matching ALB SG can
## reach them on port 80. SSH is intentionally NOT open; use SSM Session
## Manager if you need a shell.

resource "aws_security_group" "frontend_ec2_sg" {
  name        = "${local.name_prefix}-frontend-ec2-sg"
  description = "EB instance SG for the frontend"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "HTTP from frontend ALB"
    protocol        = "tcp"
    from_port       = 80
    to_port         = 80
    security_groups = [aws_security_group.frontend_alb_sg.id]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "backend_ec2_sg" {
  name        = "${local.name_prefix}-backend-ec2-sg"
  description = "EB instance SG for the API"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "HTTP from backend ALB"
    protocol        = "tcp"
    from_port       = 80
    to_port         = 80
    security_groups = [aws_security_group.backend_alb_sg.id]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}
