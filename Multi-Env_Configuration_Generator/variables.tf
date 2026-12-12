variable "app_name" {
  type        = string
  description = "Define application name"

  validation {
    condition     = length(trimspace(var.app_name)) > 0
    error_message = "Application name cannot be empty."
  }
}

variable "environments" {
  type = map(object({
    instance_type = string
    port          = number
    replicas      = number
  }))
  description = "Define environment variables"

  validation {
    condition = alltrue([
      for env_name in keys(var.environments) : contains(["dev", "staging", "prod"], env_name)
    ])
    error_message = "Environment must be dev, staging, or prod."
  }

  validation {
    condition = alltrue([
      for env in values(var.environments) : env.port >= 1 && env.port <= 65535
    ])
    error_message = "Port must be between 1 and 65535."
  }

  validation {
    condition = alltrue([
      for env in values(var.environments) : env.replicas >= 1
    ])
    error_message = "Replicas must be at least 1."
  }
}

variable "api_token" {
  type        = string
  description = "Application API token"
  sensitive   = true
}
