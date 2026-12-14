variable "aws_region" {
  description = "AWS region where the EC2 instance will be created"
  type        = string
  default     = "ap-south-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-gov)?-[a-z]+-[0-9]+$", var.aws_region))
    error_message = "Provide a valid AWS region name, such as ap-south-1."
  }
}

variable "ami_id" {
  description = "Amazon Machine Image ID valid for the selected AWS region"
  type        = string

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    error_message = "ami_id must be a valid-looking AMI ID, for example ami-0123456789abcdef0."
  }
}

variable "default_instance_type" {
  description = "Fallback instance type for workspaces not listed in instance_types"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.default_instance_type)
    error_message = "Choose one of: t3.micro, t3.small, t3.medium, or t3.large."
  }
}

variable "instance_types" {
  description = "Instance type per Terraform workspace"
  type        = map(string)

  default = {
    dev  = "t3.micro"
    test = "t3.small"
    prod = "t3.medium"
  }

  validation {
    condition = alltrue([
      for instance_type in values(var.instance_types) :
      contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], instance_type)
    ])
    error_message = "All workspace instance types must be one of: t3.micro, t3.small, t3.medium, or t3.large."
  }

  validation {
    condition     = alltrue([for workspace in keys(var.instance_types) : contains(["dev", "test", "prod"], workspace)])
    error_message = "Workspace keys must be dev, test, or prod."
  }
}
