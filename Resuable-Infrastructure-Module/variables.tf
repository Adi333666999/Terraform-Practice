variable "app_name" {
  type        = string
  description = "To define application name"
}

variable "environment" {
  type = map(object({
    instance_type = string
    port          = number
    replicas      = number
    debug_enabled = bool
  }))

}