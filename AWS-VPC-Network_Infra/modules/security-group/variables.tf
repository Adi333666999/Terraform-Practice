variable "project_name" {
  type        = string
  description = "naming/tagging the security group"
}

variable "vpc_id" {
  type        = string
  description = "AWS knows which VPC to attach the security group "
}

variable "ingress_rules" {
  type = map(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_block  = list(string)
  }))

}