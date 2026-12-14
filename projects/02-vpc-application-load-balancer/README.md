# Project 2 — VPC web tier with an Application Load Balancer

Build a small AWS web tier across two Availability Zones using Terraform.

## Architecture
- One VPC with two public subnets in separate available Availability Zones
- Internet gateway and public route table
- Application Load Balancer
- Two Amazon Linux 2023 EC2 web instances
- ALB security group accepts HTTP; instance security group accepts HTTP only from the ALB security group
- Target group and health checks

## Skills demonstrated
VPC networking, subnetting, routing, security-group references, data sources, count, user data, load balancing, health checks, variables, and outputs.

## Prerequisites
Terraform 1.5+, AWS CLI credentials, and permission to create VPC, EC2, security-group, and ELB resources.

## Deploy
Run from this directory:

    terraform init
    terraform fmt -check
    terraform validate
    terraform plan
    terraform apply
    terraform output load_balancer_dns_name

Open the output DNS name in a browser using HTTP. Refresh to observe responses from the web instances.

Destroy resources when finished:

    terraform destroy

## Security and cost notes
- Default ALB ingress CIDR is open to the internet for demonstration. Set allowed_http_cidr to a trusted CIDR where appropriate.
- EC2 instances have no public inbound HTTP rule; traffic reaches them through the ALB security group.
- This is a learning environment, not production architecture. Production would normally use private application subnets, HTTPS with ACM, logging, autoscaling, and tighter egress controls.
- Review costs before applying. ALB and networking resources can incur charges.
