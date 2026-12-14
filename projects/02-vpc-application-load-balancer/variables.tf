variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}
variable "project_name" {
  description = "Resource name prefix"
  type        = string
  default     = "tf-web-demo"
}
variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "dev"
}
variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.20.0.0/16"
}
variable "instance_type" {
  description = "Web instance type"
  type        = string
  default     = "t3.micro"
}
variable "allowed_http_cidr" {
  description = "CIDR allowed to access the ALB over HTTP; restrict where possible"
  type        = string
  default     = "0.0.0.0/0"
}
