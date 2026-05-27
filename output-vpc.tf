output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.soley.id
}

output "public_subnet1_id" {
  description = "The ID of the first public subnet"
  value       = aws_subnet.meridian-public-subnet-1.id
}

output "public_subnet2_id" {
  description = "The ID of the second public subnet"
  value       = aws_subnet.meridian-public-subnet-2.id
}

output "private_subnet1_id" {
  description = "The ID of the first private subnet"
  value       = aws_subnet.meridian-private-subnet-1.id
}

output "private_subnet2_id" {
  description = "The ID of the second private subnet"
  value       = aws_subnet.meridian-private-subnet-2.id
}

output "frontend_url" {
  description = "Frontend DNS name."
  value       = "https://${aws_route53_record.frontend_domain_record.name}"
}

output "api_url" {
  description = "API DNS name."
  value       = "https://${aws_route53_record.backend_domain_record.name}"
}
