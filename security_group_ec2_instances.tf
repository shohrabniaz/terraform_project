## Security group for Frontend EC2 instances
resource "aws_security_group" "frontend_ec2_sg" {
  name        = "meridian-frontend-sg"
  description = "Security group for the Frontend EC2 instances"
  vpc_id      = aws_vpc.soley.id

  ingress {
    protocol    = "tcp"
    from_port   = 22
    to_port     = 22
    cidr_blocks = var.admin_ssh_cidr_blocks
  }

  ingress {
    protocol        = "tcp"
    from_port       = 80
    to_port         = 80
    security_groups = [aws_security_group.frontend_alb_sg.id] # Reference to the frontend ALB security group
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

}

# Backend EC2 Security Group
resource "aws_security_group" "backend_ec2_sg" {
  name        = "meridian-api-sg"
  description = "Security group for the Backend EC2 instances"
  vpc_id      = aws_vpc.soley.id

  ingress {
    protocol    = "tcp"
    from_port   = 22
    to_port     = 22
    cidr_blocks = var.admin_ssh_cidr_blocks
  }

  ingress {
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
