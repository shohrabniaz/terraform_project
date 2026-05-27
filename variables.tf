## Project-wide variables.
## Sensitive values (passwords, tokens, zone IDs you'd rather not commit) belong
## in a local terraform.tfvars file. See terraform.tfvars.example.

variable "project_name" {
  description = "Short, DNS-safe name used as a prefix for tags and resource names."
  type        = string
  default     = "meridian"
}

variable "environment" {
  description = "Deployment environment name (dev / staging / prod). Used in tags and secret names."
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-west-1"
}

variable "availability_zone1" {
  description = "First AZ. Must be in var.aws_region."
  type        = string
  default     = "us-west-1a"
}

variable "availability_zone2" {
  description = "Second AZ. Must be in var.aws_region."
  type        = string
  default     = "us-west-1b"
}

## Networking

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet1_cidr_block" {
  description = "CIDR for public subnet 1 (AZ1)."
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet2_cidr_block" {
  description = "CIDR for public subnet 2 (AZ2)."
  type        = string
  default     = "10.0.2.0/24"
}

variable "private_subnet1_cidr_block" {
  description = "CIDR for private subnet 1 (AZ1)."
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_subnet2_cidr_block" {
  description = "CIDR for private subnet 2 (AZ2)."
  type        = string
  default     = "10.0.4.0/24"
}

## DNS

variable "route53_zone_id" {
  description = "Route 53 hosted zone ID that owns var.domain_name."
  type        = string
}

variable "domain_name" {
  description = "Base domain managed by var.route53_zone_id (e.g. example.com)."
  type        = string
}

variable "api_subdomain" {
  description = "Subdomain (under var.domain_name) for the API."
  type        = string
  default     = "api-dev"
}

variable "frontend_subdomain" {
  description = "Subdomain (under var.domain_name) for the frontend."
  type        = string
  default     = "app-dev"
}

## Compute

variable "ec2_key_pair_name" {
  description = "Name of an existing EC2 key pair used for EB instances."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for Elastic Beanstalk environments."
  type        = string
  default     = "t3.micro"
}

## RDS

variable "rds_multi_az" {
  description = "Run RDS in multi-AZ (production) or single-AZ (cheap)."
  type        = bool
  default     = false
}

variable "rds_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

## Third-party / OAuth integration credentials.
## Wired into Secrets Manager so the app reads them at runtime.
## Override these in terraform.tfvars (which is gitignored).

variable "oauth_username" {
  description = "OAuth integration: service username."
  type        = string
  default     = ""
  sensitive   = true
}

variable "oauth_password" {
  description = "OAuth integration: service password."
  type        = string
  default     = ""
  sensitive   = true
}

variable "oauth_subscription_key" {
  description = "OAuth integration: API subscription key."
  type        = string
  default     = ""
  sensitive   = true
}

variable "oauth_tenant_id" {
  description = "OAuth integration: tenant ID."
  type        = string
  default     = ""
  sensitive   = true
}

variable "oauth_client_id" {
  description = "OAuth integration: client ID."
  type        = string
  default     = ""
  sensitive   = true
}

variable "oauth_client_secret" {
  description = "OAuth integration: client secret."
  type        = string
  default     = ""
  sensitive   = true
}

## Generic third-party API credentials (vaulted in Secrets Manager).

variable "thirdparty_access_token" {
  description = "Third-party API access token."
  type        = string
  default     = ""
  sensitive   = true
}

variable "thirdparty_vault" {
  description = "Third-party API vault identifier."
  type        = string
  default     = ""
}

variable "thirdparty_project" {
  description = "Third-party API project identifier."
  type        = string
  default     = ""
}

variable "thirdparty_url" {
  description = "Third-party API base URL."
  type        = string
  default     = ""
}

## Common tags

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "terraform"
  }

  name_prefix = "${var.project_name}-${var.environment}"

  api_fqdn      = "${var.api_subdomain}.${var.domain_name}"
  frontend_fqdn = "${var.frontend_subdomain}.${var.domain_name}"
}
