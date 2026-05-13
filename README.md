# meridian — AWS infrastructure

Terraform for a small SaaS dashboard product: React frontend, Python API backend, PostgreSQL, all on AWS Elastic Beanstalk with Route 53 in front.

Built as a hands-on reference for what a *minimal* but *complete* AWS web app looks like end-to-end in Terraform — no module fan-out, no abstractions, every resource explicit so it can be read top to bottom.

> Companion to [`multi-cloud-iac-examples`](https://github.com/shohrabniaz/multi-cloud-iac-examples). That one shows breadth (one example per pattern, three clouds). This one shows depth — a single complete stack.

## Architecture

```mermaid
graph LR
  U[User] --> R53[Route 53<br/>meridian.dev]
  R53 --> ALBFE[ALB - frontend]
  R53 --> ALBAPI[ALB - api]
  ALBFE --> EBFE[Elastic Beanstalk<br/>Frontend - React]
  ALBAPI --> EBAPI[Elastic Beanstalk<br/>API - Python]
  EBAPI --> RDS[(RDS PostgreSQL 14<br/>private subnet)]
  EBAPI --> SM[Secrets Manager<br/>DB + integrations]
  S3[S3] -. SQL seed .-> RDS
```

## Files

```
terraform_project/
├── vpc.tf                                    VPC, IGW, NAT, route tables, subnets
├── security_group_alb.tf                     ALB ingress SG
├── security_group_ec2_instances.tf           EB instance SG
├── rds_security_group.tf                     RDS SG (DB port from EB SG only)
├── rds_parameter_group.tf                    PG 14 parameter group
├── db_subnet_group.tf                        Subnet group for RDS multi-AZ
├── rds_instance_with_secret.tf               RDS instance, password from SM
├── rds_restore_schema_from_s3.tf             S3 -> RDS schema bootstrap
├── eb-meridian-backend-api_v3-final.tf       EB env: API
├── eb-dashboard-frontend_v3-final.tf         EB env: frontend
├── s3_iam_acces_for_eb.tf                    EB instance role: S3 read
├── iam.tf                                    Service role + instance profile
├── Secret_Manager.tf                         App secrets in Secrets Manager
├── cdd_secret.tf                             Secondary secret store
├── fraxon-variable.tf                        OAuth integration variables
├── secret-fraxon.tf                          OAuth credentials in Secrets Manager
├── route53_backend.tf                        API DNS record
├── route53_frontend.tf                       Frontend DNS record
├── output-vpc.tf                             VPC outputs
├── variable.tf                               Top-level variables
└── provider.tf                               AWS provider config
```

## Why these choices

**Elastic Beanstalk instead of ECS / EKS.** For a two-service web app with one DB this gives you about 80% of what container orchestration buys with 10% of the surface area to learn. The right move for small teams without an existing Kubernetes practice.

**Secrets Manager, not env vars.** The DB password and the OAuth integration credentials live in Secrets Manager; EB config has Secrets Manager references rather than plaintext. Rotation is one API call, not a redeploy.

**Schema bootstrap from S3.** `rds_restore_schema_from_s3.tf` wires a one-shot job that pulls the latest schema dump from S3 and applies it. Lets you rebuild RDS without losing the schema baseline. Data backups are handled separately (RDS automated snapshots).

**Single-AZ RDS, multi-AZ-ready.** Cheap to run for non-prod. Flip `multi_az = true` for prod — the subnet group already spans two AZs.

## How to use this

This is a reference, not a module. Read it top to bottom, copy the patterns you need into your own root, swap names. Or fork and modify in place.

```bash
# Prerequisites:
#   - AWS credentials configured
#   - terraform >= 1.5

terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

`terraform.tfvars` is intentionally not committed. Required inputs are listed in `variable.tf`.

## Cleanup notes

This repo was tidied up to remove environment-specific identifiers, drop committed state files (now gitignored), and trim legacy `.tf_bak` / `.tf_old` snapshots so the working set is the only thing visible.

## License

MIT
