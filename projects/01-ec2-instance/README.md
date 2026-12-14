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

## Skills demonstrated

- Terraform provider and version constraints
- AWS authentication through the local AWS credential chain
- Data sources and dynamic AMI discovery
- Input variables and resource tagging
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
terraform plan
terraform apply
terraform output
```

The default region is `ap-south-1`. Override it when needed:

```bash
terraform plan -var="aws_region=us-east-1"
```

To remove the instance after testing:

```bash
terraform destroy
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
└── README.md
```
