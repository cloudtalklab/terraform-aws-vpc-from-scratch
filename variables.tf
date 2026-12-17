variable "region" {
  description = "The Amazon Web Services region to build in."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "A short name used to label (tag) everything this exercise creates."
  type        = string
  default     = "cloudtalklab-vpc-demo"
}

variable "vpc_cidr" {
  description = "The address range (CIDR block) for the whole VPC. /16 gives about 65,536 addresses."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "The smaller address range (CIDR block) for the public subnet. Must fit inside vpc_cidr. /24 gives 256 addresses."
  type        = string
  default     = "10.0.1.0/24"
}
