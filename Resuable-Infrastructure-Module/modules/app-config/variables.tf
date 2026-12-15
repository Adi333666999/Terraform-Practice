variable "app_name" {
    type = string
    description = "Need to declare application name"

    validation {
      condition = length(trimspace(var.app_name)) > 0
      error_message = "Application name cannot be empty"
    }
}

variable "environment" {
    type = string
    description = "Need to declare specific environment"

    validation {
      condition = contains(["dev", "staging", "prod"], var.environment)
      error_message = "Environment should be dev, staging or prod"
    }
}

variable "instance_type" {
    type = string
    description = "Need specific instance type"
}

variable "port" {
    type = number
    description = "Need specific port number"

    validation {
      condition = var.port >= 1 && var.port <= 65535
      error_message = "Port must be between 1 to 65535"
    }
}

variable "replicas" {
    type = number
    description = "Need to define specific replicas for each environment"

    validation {
      condition = var.replicas >= 1
      error_message = "Replicas must be atleast 1"
    }
}

variable "debug_enabled" {
    type = bool
    description = "For specific environment debug"
}