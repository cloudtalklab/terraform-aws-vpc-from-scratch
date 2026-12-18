# Learn Terraform from Scratch, Part 2: Modules for Absolute Beginners
# Cloud Talk Lab hands-on exercise (continues from Part 1, your first Amazon Web Services VPC)
#
# The root module. It CALLS our own local module "simple-vpc" two times:
#   1. dev_vpc   -> a development network (10.10.0.0/16)
#   2. prod_vpc  -> a production network  (10.20.0.0/16)
# One blueprint, two networks. Change the module once and both get the fix.

terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = var.project_name
      ManagedBy = "terraform"
    }
  }
}

# ---------- Call 1: the development VPC ----------
module "dev_vpc" {
  source = "./modules/simple-vpc"

  vpc_name   = "${var.project_name}-dev"
  cidr_block = "10.10.0.0/16"
}

# ---------- Call 2: the production VPC ----------
module "prod_vpc" {
  source = "./modules/simple-vpc"

  vpc_name   = "${var.project_name}-prod"
  cidr_block = "10.20.0.0/16"
}
