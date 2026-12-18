# OUTPUTS: values this module hands back OUT to the caller
output "vpc_id" {
  description = "The ID of the VPC this module created."
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "The ID of the public subnet this module created."
  value       = aws_subnet.public.id
}
