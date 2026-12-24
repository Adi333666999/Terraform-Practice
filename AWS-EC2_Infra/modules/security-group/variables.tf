variable "vpc_id" {
  type        = string
  description = "VPC ID where security group will be created"
}

variable "project_name" {
  type        = string
  default     = "project07"
  description = "Project name used for naming and tagging purpose"
}

variable "app_port" {
  type        = number
  description = "Port on which application server HTTP traffic"
  default     = 80
}