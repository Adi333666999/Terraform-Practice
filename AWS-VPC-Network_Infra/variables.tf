variable "project_name" {
  type        = string
  description = "Define project name"
}

variable "vpc_cidr" {
  type        = string
  description = "Define VPC CIDR block"
}

variable "public_subnets" {
  type = map(object({
    cidr = string
    az   = string
  }))
  description = "Map of public subnets with CIDR block and availability zone"
}

variable "private_subnets" {
  type = map(object({
    cidr = string
    az   = string
  }))
  description = "Map of private subnets with CIDR block and availability zone"
}

variable "ingress_rules" {
  type = map(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_block  = list(string)
  }))
  description = "Map of ingress rules for the application security group"
}
