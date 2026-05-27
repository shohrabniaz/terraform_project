output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = [aws_subnet.public_1.id, aws_subnet.public_2.id]
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = [aws_subnet.private_1.id, aws_subnet.private_2.id]
}

output "rds_endpoint" {
  description = "Connection endpoint for the RDS Postgres instance."
  value       = aws_db_instance.postgres.endpoint
}

output "api_url" {
  description = "Public URL of the API."
  value       = "https://${local.api_fqdn}"
}

output "frontend_url" {
  description = "Public URL of the frontend."
  value       = "https://${local.frontend_fqdn}"
}

output "deployment_artifacts_bucket" {
  description = "S3 bucket used for app/EB deployment artifacts and schema seeds."
  value       = aws_s3_bucket.deployment_artifacts.bucket
}
