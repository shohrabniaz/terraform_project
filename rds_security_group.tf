resource "aws_security_group" "rds_sg" {
  name        = "meridian-rds-sg"
  description = "Security group for Meridian RDS"
  vpc_id      = aws_vpc.soley.id

  ingress {
    description      = "Access from Backend EC2 instances"
    protocol         = "tcp"
    from_port        = 5432
    to_port          = 5432
    security_groups  = [aws_security_group.backend_ec2_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-rds-sg"
    Project     = var.project_name
    Environment = var.environment
  }
}
