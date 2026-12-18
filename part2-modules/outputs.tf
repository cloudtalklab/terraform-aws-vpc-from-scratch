# Root outputs read values FROM the modules with module.<call name>.<output name>
output "dev_vpc_id" {
  description = "The ID of the development VPC built by module.dev_vpc."
  value       = module.dev_vpc.vpc_id
}

output "prod_vpc_id" {
  description = "The ID of the production VPC built by module.prod_vpc."
  value       = module.prod_vpc.vpc_id
}

output "dev_public_subnet_id" {
  description = "The ID of the public subnet inside the development VPC."
  value       = module.dev_vpc.public_subnet_id
}

output "prod_public_subnet_id" {
  description = "The ID of the public subnet inside the production VPC."
  value       = module.prod_vpc.public_subnet_id
}
