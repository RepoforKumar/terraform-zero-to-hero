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
module "ec2" {
  source        = "./modules/ec2"
  name          = "terraform-${terraform.workspace}-instance"
  ami_id        = var.ami_id
  instance_type = lookup(var.instance_types, terraform.workspace, var.default_instance_type)
  environment   = terraform.workspace
}
