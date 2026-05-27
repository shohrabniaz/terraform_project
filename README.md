# Meridian AWS Platform

Production-shaped Terraform for a small SaaS dashboard on AWS. Meridian provisions the network, application runtime, database, secrets, DNS, TLS, and artifact storage needed to run a React frontend and Python API backed by PostgreSQL.

This repository was previously a generic `terraform_project`; the project identity is now Meridian, with `meridian-aws-platform` as the recommended repository name.

## What this deploys

- A two-AZ VPC with public and private subnets
- Internet gateway, NAT gateway, and route tables
- Internal Elastic Beanstalk environments for the API and frontend
- Application load balancers with ACM certificates
- Route 53 DNS records for frontend and API hostnames
- Private RDS PostgreSQL 14 instance
- Secrets Manager entries for database and integration credentials
- S3 bucket for deployment artifacts and schema seed files
- IAM roles and policies for Elastic Beanstalk and RDS restore access

## Architecture

```mermaid
graph LR
  U[User] --> R53[Route 53]
  R53 --> FEALB[Frontend ALB]
  R53 --> APIALB[API ALB]
  FEALB --> FEEB[Elastic Beanstalk frontend]
  APIALB --> APIEB[Elastic Beanstalk API]
  APIEB --> RDS[(RDS PostgreSQL 14)]
  APIEB --> SM[Secrets Manager]
  S3[S3 deployment artifacts] -. seed files .-> RDS
```

Default DNS names are derived from `environment` and `domain_name`:

- Frontend: `https://dev.meridian.dev`
- API: `https://api-dev.meridian.dev`

Override `environment` and `domain_name` in `terraform.tfvars` for other deployments.

## Repository layout

| File | Purpose |
| --- | --- |
| `provider.tf` | Terraform and provider requirements |
| `variable.tf` / `fraxon-variable.tf` | Core, DNS, SSH, and integration variables |
| `vpc.tf` | VPC, subnets, route tables, internet gateway, NAT gateway |
| `security_group_*.tf` / `rds_security_group.tf` | ALB, EC2, and database security groups |
| `eb-meridian-backend-api_v3-final.tf` | API Elastic Beanstalk application and environment |
| `eb-dashboard-frontend_v3-final.tf` | Frontend Elastic Beanstalk application and environment |
| `rds_instance_with_secret.tf` | PostgreSQL instance and generated database password |
| `Secret_Manager.tf`, `secret-fraxon.tf`, `cdd_secret.tf` | Secrets Manager resources |
| `s3_deployment_artifacts.tf` | Private deployment artifact bucket |
| `rds_restore_schema_from_s3.tf`, `s3_iam_acces_for_eb.tf`, `iam.tf` | IAM policies and instance profile wiring |
| `route53_backend.tf`, `route53_frontend.tf` | Public DNS records |
| `output-vpc.tf` | Useful stack outputs |
| `terraform.tfvars.example` | Safe starter values for local configuration |

## Prerequisites

- Terraform 1.5 or newer
- AWS credentials configured for the target account
- A Route 53 hosted zone for `domain_name`
- An existing EC2 key pair for Elastic Beanstalk instances
- A globally unique S3 bucket name for deployment artifacts

## Quick start

1. Copy the example variables file:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars`:

   - Set `route53_zone_id` to your hosted zone ID.
   - Set `ec2_key_name` to an existing key pair.
   - Set `deployment_artifacts_bucket_name` to a globally unique bucket name.
   - Restrict `admin_ssh_cidr_blocks` to trusted IP addresses.
   - Replace all integration secret placeholders before applying.

3. Initialize and review the plan:

   ```bash
   terraform init
   terraform fmt -recursive
   terraform validate
   terraform plan -var-file=terraform.tfvars
   ```

4. Apply when the plan matches expectations:

   ```bash
   terraform apply -var-file=terraform.tfvars
   ```

## Configuration notes

The project intentionally keeps all resources in a single root module so the full stack can be read end to end. It is meant to be a deployable reference implementation, not a reusable Terraform module.

Important inputs:

| Variable | Description |
| --- | --- |
| `project_name` | Prefix for names and tags. Defaults to `meridian`. |
| `environment` | Environment name used in DNS and resource names. Defaults to `dev`. |
| `domain_name` | Base DNS zone, such as `meridian.dev`. |
| `route53_zone_id` | Hosted zone ID for the base domain. |
| `ec2_key_name` | Existing key pair used by Elastic Beanstalk EC2 instances. |
| `deployment_artifacts_bucket_name` | Unique S3 bucket name for deployment files. |
| `admin_ssh_cidr_blocks` | CIDR allowlist for SSH access to instances. |

Secret values should stay in local `terraform.tfvars` or your CI/CD secret store. The repo ignores `*.tfvars` by default and only commits `terraform.tfvars.example`.

## Security posture

- RDS is private and only accepts PostgreSQL traffic from the API EC2 security group.
- Deployment artifacts are stored in a private S3 bucket with public access blocked.
- Application secrets are written to AWS Secrets Manager instead of being committed.
- Elastic Beanstalk instances receive scoped S3 and Secrets Manager permissions rather than account-wide administrator access.
- SSH ingress is controlled by `admin_ssh_cidr_blocks`; use narrow `/32` entries whenever possible.

## Cleanup

Destroy the stack when it is no longer needed:

```bash
terraform destroy -var-file=terraform.tfvars
```

Review retained data requirements before destroying production-like environments. The sample RDS configuration skips final snapshots to keep test cleanup simple.

## License

Apache License 2.0. See [`LICENSE`](LICENSE).
