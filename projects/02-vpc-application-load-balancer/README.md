# Project 2 — Build a two-AZ VPC web tier with an Application Load Balancer

Build a small AWS web application tier across two Availability Zones using Terraform. An internet-facing Application Load Balancer receives HTTP traffic and distributes it across two EC2 web instances. The instances accept web traffic only from the ALB security group.

## Architecture

```mermaid
flowchart TD
    U["Internet user"] -->|"HTTP :80"| ALB["Application Load Balancer"]
    subgraph VPC["AWS VPC — 10.20.0.0/16"]
      IGW["Internet Gateway"] --- RT["Public route table<br/>0.0.0.0/0 → IGW"]
      ALB --> TG["Target group<br/>HTTP health checks"]
      subgraph AZ1["Availability Zone 1"]
        S1["Public subnet 1"] --> EC1["EC2 web server 1<br/>Apache HTTPD"]
      end
      subgraph AZ2["Availability Zone 2"]
        S2["Public subnet 2"] --> EC2["EC2 web server 2<br/>Apache HTTPD"]
      end
      TG -->|"HTTP :80"| EC1
      TG -->|"HTTP :80"| EC2
    end
```

**Traffic and security flow**

1. The internet-facing ALB receives HTTP requests on port 80.
2. The ALB security group controls which client CIDRs may connect.
3. The ALB forwards requests through its target group to registered EC2 targets on port 80.
4. The web-instance security group permits HTTP only from the ALB security group.
5. The target group's health checks monitor the web instances and route traffic to healthy targets.

The EC2 instances are placed in public subnets for this learning exercise, but their security group does not allow direct inbound HTTP from the internet. Production designs would normally place application instances in private subnets.

## AWS resources

| Resource | Purpose |
|---|---|
| VPC | Isolated network for the application |
| Two public subnets | Place resources in separate available Availability Zones |
| Internet gateway and route table | Provide internet routing for public resources |
| ALB security group | Restrict inbound HTTP access to the load balancer |
| Web security group | Allow HTTP only from the ALB security group |
| Two EC2 instances | Run the Apache web server and display instance identity |
| Application Load Balancer | Distribute incoming requests |
| Target group and health checks | Track target health and route requests |
| HTTP listener | Forward port 80 traffic to the target group |

Resources use common Project, Environment, and ManagedBy tags to make them easier to identify and manage.

## Skills demonstrated

- AWS VPC design, subnetting, and routing
- Availability Zone discovery with Terraform data sources
- Security-group references and least-privilege traffic paths
- EC2 provisioning with a user-data bootstrap script
- Application Load Balancer, target groups, listeners, and health checks
- Terraform variables, validation, locals, resource tagging, and outputs
- Multi-environment configuration using variable files

## Prerequisites

- Terraform 1.5 or later
- AWS CLI installed and configured
- An AWS account and an identity permitted to manage VPC, EC2, security groups, and Elastic Load Balancing resources

Use an IAM role or AWS IAM Identity Center where possible. Do not store credentials in Terraform files or commit local credentials.

## Environment configuration

The project includes example variable files:

- `dev.tfvars.example` — development settings using `t3.micro`.
- `prod.tfvars.example` — a larger example using `t3.medium`; it is for demonstrating variable separation, not a production-ready architecture.

Copy the development example in PowerShell:

```powershell
Copy-Item dev.tfvars.example dev.tfvars
```

Review the values, then run:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

To use the production example, copy `prod.tfvars.example` to `prod.tfvars` and replace `dev.tfvars` with `prod.tfvars` in the commands. The example uses the documentation-only IP range `203.0.113.10/32`; replace it with your actual trusted public IP/CIDR before deployment.

Local `.tfvars` files are ignored by Git. Commit only the sanitized `.tfvars.example` templates. Never put secrets in variable files.

## Verify the application

After deployment, retrieve the ALB DNS name:

```bash
terraform output -raw load_balancer_dns_name
```

Open `http://<load-balancer-dns-name>` in a browser. Refresh the page to observe responses from the web instances. Initial health checks may take a few minutes while EC2 user data installs and starts Apache.

Other useful outputs:

```bash
terraform output vpc_id
terraform output web_instance_ids
```

## Clean up

Remove the resources created with the same variable file:

```bash
terraform destroy -var-file="dev.tfvars"
```

Use `prod.tfvars` instead if you deployed with that file. Confirm the plan before approving destruction.

## Security, availability, and cost notes

- The default ALB ingress CIDR is `0.0.0.0/0` to make the demo reachable. Restrict `allowed_http_cidr` to a trusted IP range when possible.
- This example uses HTTP, not HTTPS. Production services should use an HTTPS listener and an ACM certificate.
- EC2 instances are in public subnets in this learning version. Their security group accepts HTTP only from the ALB security group; it does not provide direct internet access to the web port.
- Egress is open in the example security groups to allow package installation and response traffic. Production egress should be deliberately restricted.
- ALB, EC2, and networking resources can incur charges. Review AWS pricing before applying and destroy resources after testing.
- This is a learning project, not a production reference architecture. Production deployments should consider private application subnets, NAT or controlled egress, HTTPS, access logging, monitoring, autoscaling, patch management, and centralized Terraform state with locking.

## Project structure

```text
02-vpc-application-load-balancer/
├── main.tf
├── variables.tf
├── outputs.tf
├── user_data.sh
├── dev.tfvars.example
├── prod.tfvars.example
└── README.md
```
