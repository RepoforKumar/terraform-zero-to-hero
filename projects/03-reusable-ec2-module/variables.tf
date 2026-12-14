variable "aws_region" { type = string, description = "AWS region", default = "ap-south-1" }
variable "ami_id" { type = string, description = "AMI ID valid for the selected region" }
variable "default_instance_type" { type = string, description = "Fallback instance type", default = "t3.micro" }
variable "instance_types" {
  type = map(string)
  description = "Instance type per Terraform workspace"
  default = { dev = "t3.micro", test = "t3.small", prod = "t3.medium" }
}
