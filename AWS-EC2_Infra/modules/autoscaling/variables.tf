variable "project_name" {
  type    = string
  default = "project07"
}

variable "private_subnet_ids" {
  type = list(string)

}

variable "launch_template_id" {
  type = string

}

variable "launch_template_version" {
  type    = string
  default = "$Latest"

}

variable "target_group_arn" {
  type = string

}

variable "min_size" {
  type    = number
  default = 1

}

variable "desired_capacity" {
  type    = number
  default = 2

}

variable "max_size" {
  type    = number
  default = 3

}