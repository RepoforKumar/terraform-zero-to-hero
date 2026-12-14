# Project 1 — Provision an EC2 instance

Deploy a tagged Amazon Linux 2023 EC2 instance using Terraform and the AWS provider.

## Skills demonstrated
- Provider and version constraints
- Data sources to discover the latest Amazon Linux 2023 AMI
- Input variables, resource tags, and outputs
- Terraform plan, apply, and destroy lifecycle

## Prerequisites
- Terraform 1.5+
- AWS CLI credentials with permissions to manage EC2
- An AWS account

Do not put access keys in Terraform files or commit local credentials. Prefer an IAM role or AWS IAM Identity Center.

## Run
From this directory:

    terraform init
    terraform fmt -check
    terraform validate
    terraform plan
    terraform apply
    terraform output

When finished, remove resources to avoid ongoing charges:

    terraform destroy

The default region is ap-south-1. Override it with -var="aws_region=us-east-1" if needed.

## Cost and safety
EC2 usage can incur charges. Review the plan and AWS pricing before applying. This starter project intentionally does not open inbound SSH or HTTP access.
