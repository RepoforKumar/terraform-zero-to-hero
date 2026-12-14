variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}
variable "ami_id" {
  description = "AMI ID valid for the selected region"
  type        = string
}
variable "default_instance_type" {
  description = "Fallback instance type"
  type        = string
  default     = "t3.micro"
}
variable "instance_types" {
  description = "Instance type per Terraform workspace"
  type        = map(string)
  default = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.medium"
  }
}
