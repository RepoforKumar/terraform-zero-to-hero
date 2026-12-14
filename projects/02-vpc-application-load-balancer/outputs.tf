output "load_balancer_dns_name" {
  description = "Application Load Balancer DNS name"
  value       = aws_lb.app.dns_name
}
output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}
output "web_instance_ids" {
  description = "Web EC2 instance IDs"
  value       = aws_instance.web[*].id
}
