# Project 3 — Reusable EC2 module and workspaces

Use a reusable child module to create an EC2 instance, then select instance sizing through Terraform workspaces.

## Skills demonstrated
Reusable child modules, module inputs and outputs, workspace-aware configuration, map variables, lookup, and environment tagging.

## Configure and run
Copy terraform.tfvars.example to terraform.tfvars and set an AMI ID valid for the selected AWS region.

    terraform init
    terraform fmt -check
    terraform validate
    terraform workspace new dev
    terraform plan
    terraform apply

Create another environment with terraform workspace new test. The workspace selects the matching instance type from instance_types.

Clean up each workspace separately:

    terraform workspace select test
    terraform destroy
    terraform workspace select dev
    terraform destroy

## Important
Workspaces are useful for simple isolated state instances, but are not a complete environment-isolation or access-control strategy. Production environments should consider separate root configurations, accounts, and state backends with appropriate permissions.
