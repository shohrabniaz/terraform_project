## S3 bucket used for:
##   - EB application versions (zipped builds)
##   - SQL seed dumps consumed by rds_restore_schema_from_s3.tf
##
## Private, versioned, encrypted, public access fully blocked.

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "deployment_artifacts" {
  bucket = "${local.name_prefix}-deploy-${random_id.bucket_suffix.hex}"

  tags = {
    Name = "${local.name_prefix}-deploy"
  }
}

resource "aws_s3_bucket_versioning" "deployment_artifacts" {
  bucket = aws_s3_bucket.deployment_artifacts.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "deployment_artifacts" {
  bucket = aws_s3_bucket.deployment_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "deployment_artifacts" {
  bucket = aws_s3_bucket.deployment_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
