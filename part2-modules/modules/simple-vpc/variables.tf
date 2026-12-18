# INPUTS: values the caller passes IN to this module
variable "vpc_name" {
  description = "The name label for this VPC, for example cloudtalklab-modules-demo-dev."
  type        = string
}

variable "cidr_block" {
  description = "The address range (CIDR block) for this VPC, for example 10.10.0.0/16."
  type        = string
}
