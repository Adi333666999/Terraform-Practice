variable "env" {
  type        = string
  description = "Deployment environment name"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "Environment must be dev, staging, prod"
  }
}

variable "application_name" {
  type        = string
  description = "Use to declare application name"

}