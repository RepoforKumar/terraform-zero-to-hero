output "instance_id" {
  description = "EC2 instance ID created by the reusable module"
  value       = module.ec2.instance_id
}

output "private_ip" {
  description = "Private IP address assigned to the EC2 instance"
  value       = module.ec2.private_ip
}

output "selected_instance_type" {
  description = "Instance type selected for the active Terraform workspace"
  value       = local.instance_type
}

output "active_workspace" {
  description = "Terraform workspace used for this deployment"
  value       = terraform.workspace
}
