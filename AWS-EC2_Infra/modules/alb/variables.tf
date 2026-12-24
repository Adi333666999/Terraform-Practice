variable "project_name" {
  type        = string
  description = "Project name used for naming and tagging"
  default     = "project07"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where the ALB and target group will be created"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "List of public subnet IDs for the ALB"
}

variable "alb_sg_id" {
  type        = string
  description = "Security group ID attached to the ALB"
}

variable "app_port" {
  type        = number
  description = "HTTP port on which the ALB listener and target group receive traffic"
  default     = 80
}
