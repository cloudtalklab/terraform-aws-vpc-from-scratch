variable "region" {
  description = "The Amazon Web Services region to build in."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "A short name used to label (tag) everything this exercise creates."
  type        = string
  default     = "cloudtalklab-modules-demo"
}
