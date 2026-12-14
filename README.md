# Terraform Infrastructure Projects

[![Terraform CI](https://github.com/RepoforKumar/terraform-zero-to-hero/actions/workflows/terraform-ci.yml/badge.svg?branch=main)](https://github.com/RepoforKumar/terraform-zero-to-hero/actions/workflows/terraform-ci.yml)

A hands-on portfolio of Infrastructure as Code (IaC) projects using **Terraform** and **AWS**. The repository is organized around deployable projects rather than a day-by-day course.

## Projects

| Project | What it builds | Key skills |
|---|---|---|
| [01 — EC2 instance](projects/01-ec2-instance/) | Amazon Linux 2023 EC2 instance | Providers, data sources, variables, outputs, lifecycle |
| [02 — VPC and Application Load Balancer](projects/02-vpc-application-load-balancer/) | Two-AZ web tier behind an ALB | VPC, subnets, routing, security groups, EC2, ALB, health checks |
| [03 — Reusable EC2 module](projects/03-reusable-ec2-module/) | Reusable child module with workspace-based sizing | Modules, inputs, outputs, workspaces, maps |

Each project has its own README with prerequisites, deployment steps, and cleanup instructions.

## Automated Terraform checks

GitHub Actions runs an independent validation and security-scan job for each of the three projects when project files or the workflow change, and on pull requests. The workflow:

1. Checks HCL formatting with `terraform fmt -check -recursive`.
2. Initializes providers with `terraform init -backend=false` so CI does not require remote-state credentials.
3. Runs `terraform validate` to check configuration structure and provider schemas.
4. Scans Terraform configuration with **Checkov** for common infrastructure security and misconfiguration risks.

Checkov currently runs in **soft-fail mode**: findings are shown in the Actions logs but do not fail the workflow. This gives the projects an initial security baseline before deciding which findings should become mandatory gates.

The workflow does **not** run `terraform plan` or `apply`, and does not need AWS credentials. A successful validation or scan is not proof that an AWS deployment will succeed; deployment permissions, quotas, regional availability, costs, and runtime behavior must still be checked separately.

## Tools and technologies

- Terraform (HCL)
- AWS provider
- Amazon EC2, VPC, Application Load Balancer, security groups
- Terraform modules, variables, outputs, data sources, and workspaces
- Checkov infrastructure-as-code security scanning
- Git and GitHub Actions

## General prerequisites

- Terraform 1.5 or later
- AWS CLI configured with an AWS identity that has the permissions required by the selected project
- An AWS account and awareness of the resources' costs

Never commit AWS credentials, private keys, Terraform state, or real secret values. Use an IAM role or AWS IAM Identity Center where possible.

## Typical workflow

Run commands from the individual project directory:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Review the plan before applying. When finished, run:

```bash
terraform destroy
```

Some projects create billable resources such as EC2 instances and load balancers. Check AWS pricing and remove resources after testing.

## Repository structure

```text
projects/
  01-ec2-instance/
  02-vpc-application-load-balancer/
  03-reusable-ec2-module/
.github/
  workflows/
    terraform-ci.yml
```

## Project status and scope

These are learning and portfolio projects, not production-ready reference architectures. Validate each configuration in your own AWS account before deployment. Production environments require additional controls such as private subnets, HTTPS, least-privilege IAM, remote state with locking, monitoring, logging, and policy/security review.

The repository also retains earlier study notes and exercises in the `Day-1` through `Day-8` directories as supporting learning material. The projects above are the recommended starting points.
