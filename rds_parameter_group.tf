resource "aws_db_parameter_group" "postgres_db_parameter_group" {
  name   = "meridian-postgres-db-parameter-group"
  family = "postgres14"

  parameter {
    name  = "log_statement"
    value = "all"
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-postgres-parameter-group"
    Project     = var.project_name
    Environment = var.environment
  }
}
