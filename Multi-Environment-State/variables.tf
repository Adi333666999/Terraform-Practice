variable "app_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "instance_count" {
  type = number
}

variable "instance_type" {
  type = string
}

variable "monitoring" {
  type = bool
}

variable "backup" {
  type = bool

}