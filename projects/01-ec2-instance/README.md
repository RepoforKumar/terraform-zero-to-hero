# Project 1 — Provision an EC2 instance with Terraform

Provision a tagged Amazon Linux 2023 EC2 instance in AWS using Terraform. This project demonstrates the core Infrastructure as Code workflow: define the desired infrastructure, preview changes, deploy, inspect outputs, and clean up.

## Architecture

The configuration runs locally. Terraform uses the AWS provider and your configured AWS identity to discover a current Amazon Linux 2023 AMI and create one EC2 instance.

```mermaid
flowchart TD
    A["Engineer runs Terraform CLI"] --> B["Terraform configuration<br/>main.tf + variables.tf"]
    B --> C["AWS provider"]
    C --> D["AWS identity<br/>AWS CLI profile / IAM role"]
    C --> E["AMI data source"]
    E --> F["Latest matching Amazon Linux 2023 AMI"]
    F --> G["EC2 instance"]
    B --> H["Terraform state<br/>tracks managed resources"]
    G --> I["Terraform outputs<br/>instance ID and public IP"]
```

### Resources and configuration

| Component | Purpose |
|---|---|
| AWS provider | Connects Terraform to the selected AWS region |
| `aws_ami` data source | Finds the most recent matching Amazon Linux 2023 image published by Amazon |
| `aws_instance` resource | Creates the EC2 virtual machine |
| Input variables | Configure region, instance type, name, and environment |
| Variable validation | Rejects unsupported instance types, environment names, region formats, and instance names |
| Outputs | Display the instance ID and public IP after deployment |
| Terraform state | Records the infrastructure Terraform manages |

## Terraform deployment lifecycle

1. **Initialize — `terraform init`**  
   Initializes the working directory and downloads the AWS provider plugin.

2. **Format — `terraform fmt -check`**  
   Checks whether the configuration follows standard Terraform formatting. Run `terraform fmt` to apply formatting if needed.

3. **Validate — `terraform validate`**  
   Checks the configuration syntax and internal consistency. It does not verify AWS permissions or guarantee that deployment will succeed.

4. **Plan — `terraform plan`**  
   Compares the configuration with the current Terraform state and proposes the changes Terraform intends to make. Review this output before proceeding.

5. **Apply — `terraform apply`**  
   Creates or updates the infrastructure after approval.

6. **Inspect — `terraform output`**  
   Displays the instance ID and public IP address exposed by the configuration.

7. **Destroy — `terraform destroy`**  
   Removes the resources managed by this project when they are no longer required.

## Environment-specific configuration

The project includes example variable files for development and production:

- `dev.tfvars.example` — small development instance configuration.
- `prod.tfvars.example` — larger example sizing and production environment tag. This is an illustrative configuration, not a production-ready architecture.

Copy the example you want to use to a local variable file. For development, in PowerShell:

```powershell
Copy-Item dev.tfvars.example dev.tfvars
```

For production:

```powershell
Copy-Item prod.tfvars.example prod.tfvars
```

Review and edit the local `.tfvars` file, then pass it explicitly:

```bash
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

Use `prod.tfvars` in place of `dev.tfvars` when selecting the production example. The `.gitignore` excludes local `.tfvars` files; commit only the sanitized `.tfvars.example` templates. Do not store passwords, access keys, or other secrets in variable files.

## Skills demonstrated

- Terraform provider and version constraints
- AWS authentication through the local AWS credential chain
- Data sources and dynamic AMI discovery
- Input variables, validation rules, and resource tagging
- Environment-specific configuration with variable files
- Terraform state and lifecycle commands
- Outputs for retrieving deployed resource attributes

## Prerequisites

- Terraform 1.5 or later
- AWS CLI installed and configured
- An AWS account and an identity with permissions to describe AMIs and manage EC2 instances, network interfaces, and related resources

Do not place AWS access keys in Terraform files or commit local credentials. Prefer an IAM role or AWS IAM Identity Center. Use least-privilege permissions.

## Deploy

Run these commands from this directory:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
terraform output
```

The default region is `ap-south-1`. Override it in your local variable file or with a command-line variable when needed.

To remove the resources created with the selected variable file:

```bash
terraform destroy -var-file="dev.tfvars"
```

## Security, state, and cost considerations

- This starter project does not configure an inbound security group rule or SSH access.
- The instance may receive a public IP depending on the default subnet behavior in the selected VPC. A public IP alone does not create an inbound access rule.
- Terraform uses a local state file by default in this project. Keep it private and do not commit it. Remote state and locking are covered in a separate learning exercise.
- EC2 instances can incur charges while running. Review the plan and AWS pricing before applying, and destroy resources after testing.
- This is a learning project, not a production-ready EC2 module. Production deployments should consider private networking, controlled egress, IAM instance profiles, monitoring, patching, and centralized remote state.

## Project structure

```text
01-ec2-instance/
├── main.tf
├── variables.tf
├── dev.tfvars.example
├── prod.tfvars.example
└── README.md
```
