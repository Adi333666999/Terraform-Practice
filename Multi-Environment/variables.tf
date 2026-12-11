variable "app_name" {
  type        = string
  description = "To define application name"

}

variable "environments" {
  type = map(object({
    instance_type = string
    port          = number
  }))
  description = "To define environment"

}