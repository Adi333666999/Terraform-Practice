variable "project_name" {
  type        = string
  description = "Project name used for naming and tagging purpose"
  default     = "project07"
}

variable "ami_id" {
  type        = string
  description = "AMI ID used for EC2 instances"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "ec2_sg_id" {
  type        = string
  description = "Security group ID attached to EC2 instances"

}

variable "user_data" {
  type        = string
  description = "Base64-encoded user data script for bootstrapping EC2 instances"

}