terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  environment = terraform.workspace

  instance_type = lookup(
    var.instance_types,
    local.environment,
    var.default_instance_type
  )

  common_tags = {
    Project     = "reusable-ec2-module"
    Environment = local.environment
    ManagedBy   = "Terraform"
  }
}

module "ec2" {
  source = "./modules/ec2"

  name          = "terraform-${local.environment}-instance"
  ami_id        = var.ami_id
  instance_type = local.instance_type
  environment   = local.environment
  tags          = local.common_tags
}
