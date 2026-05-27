## IAM role + policy for `aws_db_instance.restore_to_point_in_time` / RDS
## `restore_db_instance_from_s3` style flows. Lets RDS itself pull a SQL
## dump from the deployment artifacts bucket when bootstrapping a fresh DB
## from schema-only.
##
## Wire this role into a db restore action in your CI pipeline; not consumed
## by the always-on Postgres instance.

resource "aws_iam_role" "rds_restore" {
  name = "${local.name_prefix}-rds-restore-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = "rds.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_policy" "rds_restore" {
  name        = "${local.name_prefix}-rds-restore-policy"
  description = "Allows RDS to read schema dumps from the deployment artifacts bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket",
        ]
        Resource = [
          aws_s3_bucket.deployment_artifacts.arn,
          "${aws_s3_bucket.deployment_artifacts.arn}/*",
        ]
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "rds_restore" {
  role       = aws_iam_role.rds_restore.name
  policy_arn = aws_iam_policy.rds_restore.arn
}
