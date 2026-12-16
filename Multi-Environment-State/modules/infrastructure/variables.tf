variable "app_name" {
  type        = string
  description = "Need to declare application name"

  validation {
    condition     = length(trimspace(var.app_name)) > 0
    error_message = "Application name cannot be empty"
  }
}

variable "environment" {
  type        = string
  description = "Need to declare specific environment"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment should be dev, staging or prod"
  }
}

variable "instance_count" {
  type        = number
  description = "Need specific instance count"
}

variable "instance_type" {
  type        = string
  description = "Need specific instance type"
}

variable "monitoring" {
  type        = bool
  description = "Need to declare whether monitoring required or not"

}


variable "backup" {
  type        = bool
  description = "Need to declare whether backup required or not"
}

variable "output_dir" {
  type = string

}

