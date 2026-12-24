variable "project_name" {
  type        = string
  description = "Used for naming and tagging purpose"
  default     = "project07"

}

variable "app_port" {
  type        = number
  description = "Htttp port on which application servers traffic"
  default     = 80

}

variable "vpc_id" {
  type        = string
  description = "Existing VPC ID from project 06"

}

variable "public_subnet_ids" {
  type        = list(string)
  description = "List of 2 public subnet ids for application load balancer"

}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of 2 private subnet ids for auto scaling group ec2 instance"

}

variable "ami_id" {
  type        = string
  description = "Amazon Linux AMI ID"

}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"

}

variable "min_size" {
  type        = number
  default     = 1
  description = "Minimum no's of EC2 instance in ASG"

}

variable "desired_capacity" {
  type        = number
  default     = 2
  description = "Desired no's of Ec2 instance in ASG"

}

variable "max_size" {
  type        = number
  default     = 3
  description = "Maximum no's of EC2 instances in ASG"

}