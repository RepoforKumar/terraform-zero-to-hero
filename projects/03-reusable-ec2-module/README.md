# Project 3 — Reusable EC2 module with Terraform workspaces

Build a reusable Terraform child module that provisions an EC2 instance. The root configuration passes inputs into the module and uses Terraform workspaces to select an instance size for each named environment.

This project demonstrates how to separate reusable infrastructure implementation from environment-specific configuration.

## Architecture

```mermaid
flowchart TD
    U["Engineer"] --> CLI["Terraform CLI"]
    CLI --> ROOT["Root module<br/>main.tf + variables.tf"]
    ROOT --> WS["Active workspace<br/>dev / test / prod"]
    WS --> MAP["instance_types map<br/>selects EC2 size"]
    ROOT --> CHILD["Reusable child module<br/>modules/ec2"]
    MAP --> CHILD
    CHILD --> EC2["AWS EC2 instance"]
    CHILD --> OUT["Module outputs<br/>instance ID + private IP"]
    OUT --> ROOTOUT["Root outputs"]
    ROOT --> STATE["Workspace-specific Terraform state"]
```

## Module design

| Layer | Responsibility |
|---|---|
| Root module | Configures AWS provider, reads the active workspace, selects the instance type, and passes inputs to the child module |
| Child module | Creates the EC2 instance using supplied AMI, instance type, name, environment, and tags |
| Module outputs | Exposes the instance ID and private IP to the root module |
| Root outputs | Displays instance details, selected instance type, and active workspace |

### Workspace sizing

The default `instance_types` map selects the instance size:

| Workspace | Instance type |
|---|---|
| `dev` | `t3.micro` |
| `test` | `t3.small` |
| `prod` | `t3.medium` |
| Other workspace names | Fallback to `default_instance_type` (`t3.micro`) |

The selected workspace name is also used for the EC2 Name and Environment tags.

## Skills demonstrated

- Reusable Terraform child modules
- Module inputs, outputs, and tag propagation
- Terraform workspaces and separate workspace state
- Map variables and workspace-based configuration
- Input validation and infrastructure naming
- AWS provider configuration and EC2 provisioning
- Root module outputs for infrastructure visibility

## Prerequisites

- Terraform 1.5 or later
- AWS CLI installed and configured
- An AWS account and an identity with permission to describe the selected AMI and manage EC2 instances and related resources
- An AMI ID that exists in the selected AWS region

Use an IAM role or AWS IAM Identity Center where possible. Do not commit credentials, private keys, Terraform state, or local variable files.

## Configure

Copy the example variable file in PowerShell:

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and replace the placeholder AMI ID with a real AMI ID available in the selected AWS region. The example is intentionally not deployable until you set a valid AMI.

## Deploy a development workspace

Run these commands from this project directory:

```bash
terraform init
terraform fmt -check
terraform validate
terraform workspace new dev
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

If the `dev` workspace already exists, select it instead:

```bash
terraform workspace select dev
```

## Deploy test and production workspaces

Create or select the test workspace:

```bash
terraform workspace new test
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

Create or select the production workspace:

```bash
terraform workspace new prod
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

Each workspace has its own state, so select the intended workspace before planning, applying, or destroying resources.

## Inspect deployment outputs

```bash
terraform output active_workspace
terraform output selected_instance_type
terraform output instance_id
terraform output private_ip
```

## Clean up resources

Destroy each environment separately, using the same variable file:

```bash
terraform workspace select prod
terraform destroy -var-file="terraform.tfvars"

terraform workspace select test
terraform destroy -var-file="terraform.tfvars"

terraform workspace select dev
terraform destroy -var-file="terraform.tfvars"
```

After confirming each workspace is empty, you can delete the non-current workspaces:

```bash
terraform workspace select default
terraform workspace delete prod
terraform workspace delete test
terraform workspace delete dev
```

Do not delete a workspace until its managed resources have been destroyed.

## State and environment-isolation considerations

Terraform workspaces provide separate state instances for a single configuration. They are useful for learning and simple environment separation, but they are not a complete security boundary or substitute for independent production environments.

For production systems, consider separate root configurations, AWS accounts, remote state backends, state locking, role-based access, and environment-specific deployment permissions. Protect state files because they can contain sensitive infrastructure data.

## Cost and security notes

- EC2 usage can incur charges. Review the selected instance type and AWS pricing before applying.
- The module does not create inbound security-group rules or configure SSH access.
- The AMI ID must be valid for the configured region.
- This is a learning project, not a production-ready EC2 module. Production deployments should add appropriate networking, IAM instance profiles, monitoring, patch management, and state protection.

## Project structure

```text
03-reusable-ec2-module/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── README.md
└── modules/
    └── ec2/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```
