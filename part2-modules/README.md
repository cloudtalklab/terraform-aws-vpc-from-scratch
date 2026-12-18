# Learn Terraform from Scratch, Part 2: Modules for Absolute Beginners

A hands-on follow-up from **Cloud Talk Lab** to Part 1, *Build Your First Amazon Web Services VPC*.

In Part 1 you wrote one VPC by hand. In Part 2 you learn **modules**: reusable Terraform blueprints. You will turn the Part 1 VPC idea into your own local module, `modules/simple-vpc/`, and call it **twice** (a development VPC and a production VPC) from one root `main.tf`.

---

## What is a module?

A **module** is a folder of Terraform files that you can use like a building block. It has three parts:

| Part | File | Plain-English meaning |
|---|---|---|
| **Inputs** | `variables.tf` | Values you pass **in** (for example a name and an address range) |
| **Resources** | `main.tf` | What the module builds (here, a VPC and a public subnet) |
| **Outputs** | `outputs.tf` | Values the module hands back **out** (for example the VPC ID) |

Every Terraform project is also a module: the folder where you run Terraform is called the **root module**.

**Why use modules?** Instead of copy-pasting the same VPC code for dev, staging, and prod, you write the blueprint once and call it many times with different inputs. That is cleaner, more consistent, and easier to fix in one place.

**Terraform Public Registry** (`registry.terraform.io`): a free catalog of ready-made modules shared by HashiCorp and the community, such as `terraform-aws-modules/vpc/aws`. You call one with `source = "terraform-aws-modules/vpc/aws"` and pin `version = "~> 5.0"`.

---

## Folder layout

```
part2-modules/
├── main.tf                     # root module: calls simple-vpc twice (dev_vpc, prod_vpc)
├── variables.tf                # root settings: region, project_name
├── outputs.tf                  # prints module.dev_vpc.vpc_id and module.prod_vpc.vpc_id
├── .gitignore
└── modules/
    └── simple-vpc/             # your own local module
        ├── main.tf             # aws_vpc.main + aws_subnet.public
        ├── variables.tf        # inputs: vpc_name, cidr_block
        └── outputs.tf          # outputs: vpc_id, public_subnet_id
```

---

## Prerequisites (all free, $0)

Same as Part 1: the Terraform CLI, the Amazon Web Services CLI signed in with `aws configure`, an Amazon Web Services account, and any code editor.

---

## Step-by-step

### 1. Open this folder

```bash
cd part2-modules
```

### 2. `terraform init`: download the provider and find the modules

```bash
terraform init
```

You should see:

```
Initializing modules...
- dev_vpc in modules/simple-vpc
- prod_vpc in modules/simple-vpc
```

### 3. `terraform plan`: preview safely

```bash
terraform plan
```

You should see:

```
Plan: 4 to add, 0 to change, 0 to destroy.
```

(2 calls x (1 VPC + 1 public subnet) = 4 resources.)

### 4. `terraform apply`: build it (optional)

```bash
terraform apply
```

Type `yes`. Terraform prints the four outputs, including `dev_vpc_id` and `prod_vpc_id`.

### 5. `terraform destroy`: clean up

```bash
terraform destroy
```

Type `yes`. Terraform removes all 4 resources.

---

## Cost note

VPCs and subnets have **no hourly charge**, so this exercise costs **$0**. Always run `terraform destroy` when you finish practicing.

---

## Try it yourself

1. Add a third call, `module "staging_vpc"`, with `cidr_block = "10.30.0.0/16"`, then run `terraform plan`. It should say `Plan: 6 to add`.
2. Change the public subnet in `modules/simple-vpc/main.tf` once and notice both dev and prod pick up the change.

Repo: https://github.com/cloudtalklab/terraform-aws-vpc-from-scratch
