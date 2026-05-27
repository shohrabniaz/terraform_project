resource "aws_db_parameter_group" "postgres" {
  name   = "${local.name_prefix}-postgres-pg"
  family = "postgres14"

  parameter {
    name  = "log_statement"
    value = "all"
  }

  tags = {
    Name = "${local.name_prefix}-postgres-pg"
  }
}
