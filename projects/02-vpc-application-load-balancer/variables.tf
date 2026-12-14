variable "aws_region" { type = string, description = "AWS region", default = "ap-south-1" }
variable "project_name" { type = string, description = "Resource name prefix", default = "tf-web-demo" }
variable "environment" { type = string, description = "Environment tag", default = "dev" }
variable "vpc_cidr" { type = string, description = "VPC CIDR block", default = "10.20.0.0/16" }
variable "instance_type" { type = string, description = "Web instance type", default = "t3.micro" }
variable "allowed_http_cidr" {
  type = string
  description = "CIDR allowed to access the ALB over HTTP; restrict where possible"
  default = "0.0.0.0/0"
}
