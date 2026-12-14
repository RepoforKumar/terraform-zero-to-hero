# Terraform Infrastructure Projects

A hands-on portfolio of Infrastructure as Code (IaC) projects using **Terraform** and **AWS**. The repository is organized around deployable projects rather than a day-by-day course.

## Projects

| Project | What it builds | Key skills |
|---|---|---|
| [01 — EC2 instance](projects/01-ec2-instance/) | Amazon Linux 2023 EC2 instance | Providers, data sources, variables, outputs, lifecycle |
| [02 — VPC and Application Load Balancer](projects/02-vpc-application-load-balancer/) | Two-AZ web tier behind an ALB | VPC, subnets, routing, security groups, EC2, ALB, health checks |
| [03 — Reusable EC2 module](projects/03-reusable-ec2-module/) | Reusable child module with workspace-based sizing | Modules, inputs, outputs, workspaces, maps |

Each project has its own README with prerequisites, deployment steps, and cleanup instructions.

## Tools and technologies

- Terraform (HCL)
- AWS provider
- Amazon EC2, VPC, Application Load Balancer, security groups
- Terraform modules, variables, outputs, data sources, and workspaces
- Git and GitHub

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
```

## Project status and scope

These are learning and portfolio projects, not production-ready reference architectures. Validate each configuration in your own AWS account before deployment. Production environments require additional controls such as private subnets, HTTPS, least-privilege IAM, remote state with locking, monitoring, logging, and policy/security review.

The repository also retains earlier study notes and exercises in the `Day-1` through `Day-8` directories as supporting learning material. The projects above are the recommended starting points.
