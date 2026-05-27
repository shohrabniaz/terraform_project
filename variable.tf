variable "aws_region" {
  description = "AWS region where the stack is deployed."
  type        = string
  default     = "us-west-1"
}

variable "aws_profile" {
  description = "Optional local AWS CLI profile name. Leave null to use the default provider credential chain."
  type        = string
  default     = null
}

variable "project_name" {
  description = "Short project name used in resource names and tags."
  type        = string
  default     = "meridian"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "dev"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet1_cidr_block" {
  description = "CIDR block for the first public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet2_cidr_block" {
  description = "CIDR block for the second public subnet."
  type        = string
  default     = "10.0.2.0/24"
}

variable "private_subnet1_cidr_block" {
  description = "CIDR block for the first private subnet."
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_subnet2_cidr_block" {
  description = "CIDR block for the second private subnet."
  type        = string
  default     = "10.0.4.0/24"
}

variable "availability_zone1" {
  description = "First availability zone used by the VPC subnets."
  type        = string
  default     = "us-west-1a"
}

variable "availability_zone2" {
  description = "Second availability zone used by the VPC subnets."
  type        = string
  default     = "us-west-1b"
}

variable "domain_name" {
  description = "Base DNS domain managed in Route 53."
  type        = string
  default     = "meridian.dev"
}

variable "route53_zone_id" {
  description = "Route 53 hosted zone ID for domain_name."
  type        = string
}

variable "ec2_key_name" {
  description = "Existing EC2 key pair name for Elastic Beanstalk instances."
  type        = string
}

variable "deployment_artifacts_bucket_name" {
  description = "Globally unique S3 bucket name for deployment artifacts and database seed files."
  type        = string
}

variable "admin_ssh_cidr_blocks" {
  description = "CIDR blocks allowed to SSH to Elastic Beanstalk EC2 instances."
  type        = list(string)
}
