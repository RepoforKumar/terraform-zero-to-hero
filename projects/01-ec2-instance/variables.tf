variable "aws_region" { type = string, description = "AWS region", default = "ap-south-1" }
variable "instance_type" { type = string, description = "EC2 instance type", default = "t3.micro" }
variable "name" { type = string, description = "Instance name", default = "terraform-demo-ec2" }
variable "environment" { type = string, description = "Environment tag", default = "dev" }
