variable "aws_region" {
  description = "AWS region where the EC2 instance will be created"
  type        = string
  default     = "ap-south-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-gov)?-[a-z]+-[0-9]+$", var.aws_region))
    error_message = "Provide a valid AWS region name, such as ap-south-1."
  }
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Choose one of: t3.micro, t3.small, t3.medium, or t3.large."
  }
}

variable "name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "terraform-demo-ec2"

  validation {
    condition     = can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]{2,30}$", var.name))
    error_message = "The instance name must be 3-31 characters and contain only letters, numbers, and hyphens; it must start with a letter or number."
  }
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be one of: dev, test, or prod."
  }
}
