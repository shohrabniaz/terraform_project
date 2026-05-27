## Single combined secret the API reads for DB config. Lets you rotate or
## re-point the DB without touching the EB environment.

resource "aws_secretsmanager_secret" "db_config" {
  name        = "${var.environment}/${var.project_name}/api/db-${random_id.secret_suffix.hex}"
  description = "DB connection config for ${local.name_prefix} API"
}

resource "aws_secretsmanager_secret_version" "db_config" {
  secret_id = aws_secretsmanager_secret.db_config.id
  secret_string = jsonencode({
    DATABASE = aws_db_instance.postgres.db_name
    HOST     = aws_db_instance.postgres.address
    PORT     = aws_db_instance.postgres.port
    USER     = aws_db_instance.postgres.username
    PASSWORD = aws_db_instance.postgres.password
  })
}
