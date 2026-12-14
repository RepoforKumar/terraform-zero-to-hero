variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
variable "name" {
  description = "Instance name"
  type        = string
  default     = "terraform-demo-ec2"
}
variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "dev"
}
