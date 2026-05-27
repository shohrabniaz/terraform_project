## Grants the EB instance role read access to the deployment artifacts bucket
## (for app version zips and SQL seed dumps).

resource "aws_iam_policy" "eb_s3_read" {
  name        = "${local.name_prefix}-eb-s3-read"
  description = "Read access to the deployment artifacts bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "s3:GetObject",
        "s3:ListBucket",
      ]
      Resource = [
        aws_s3_bucket.deployment_artifacts.arn,
        "${aws_s3_bucket.deployment_artifacts.arn}/*",
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "eb_s3_read" {
  role       = aws_iam_role.eb_instance.name
  policy_arn = aws_iam_policy.eb_s3_read.arn
}
