## Lets EB instances read the application secrets (DB config, integrations)
## at runtime. Read-only and scoped to this stack's secrets.

resource "aws_iam_policy" "eb_secrets_read" {
  name        = "${local.name_prefix}-eb-secrets-read"
  description = "Read app secrets created by this stack"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "secretsmanager:GetSecretValue",
        "secretsmanager:DescribeSecret",
      ]
      Resource = [
        aws_secretsmanager_secret.db_config.arn,
        aws_secretsmanager_secret.rds_master.arn,
        aws_secretsmanager_secret.oauth_integration.arn,
        aws_secretsmanager_secret.thirdparty_api.arn,
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "eb_secrets_read" {
  role       = aws_iam_role.eb_instance.name
  policy_arn = aws_iam_policy.eb_secrets_read.arn
}
