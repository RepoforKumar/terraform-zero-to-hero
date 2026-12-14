variable "name" {
  description = "Instance name"
  type        = string
}
variable "ami_id" {
  description = "AMI ID"
  type        = string
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}
variable "environment" {
  description = "Environment label"
  type        = string
}
