# Learn Terraform from Scratch: Build Your First Amazon Web Services VPC

A hands-on exercise from **Cloud Talk Lab** for people with **zero** Terraform or cloud networking experience.

In about 15 minutes you will write one small set of Terraform files, preview what they will build, build a real private network in Amazon Web Services, look at it in the console, and then remove it again.

---

## What you'll build

| Piece | What it is | Address range |
|---|---|---|
| **VPC** (Virtual Private Cloud) | Your own private, fenced-off network in Amazon Web Services | `10.0.0.0/16` (about 65,536 addresses) |
| **Public subnet** | A smaller section of that network where servers can live | `10.0.1.0/24` (256 addresses) |
| **Internet Gateway** | The door between your network and the internet | n/a |
| **Route table** | Directions: "traffic for anywhere (`0.0.0.0/0`) goes to the Internet Gateway" | n/a |
| **Route table association** | Links the public subnet to that route table | n/a |

```
                    +---------------------------------------------------------+
                    |  VPC  10.0.0.0/16                                       |
                    |                                                         |
                    |   +---------------------------+                         |
                    |   |  Public subnet            |                         |
                    |   |  10.0.1.0/24              |                         |
                    |   +-------------+-------------+                         |
                    |                 |  (route table association)            |
                    |   +-------------v-------------+     +----------------+  |
                    |   |  Route table              |     |   Internet     |  |      +------------+
                    |   |  0.0.0.0/0  ->  gateway   +---->+   Gateway      +--+----->+  Internet  |
                    |   +---------------------------+     +----------------+  |      +------------+
                    +---------------------------------------------------------+
```

**The path:** public subnet -> route table -> Internet Gateway -> the internet.

---

## Files in this folder

| File | What it does |
|---|---|
| `main.tf` | The blueprint: the provider, VPC, subnet, Internet Gateway, route table, and association |
| `variables.tf` | Settings you can change (region, names, address ranges), each with a beginner-friendly default |
| `outputs.tf` | Values Terraform prints after it builds (VPC ID, subnet ID, Internet Gateway ID) |
| `.gitignore` | Keeps local Terraform files and state out of Git |

---

## Prerequisites (all free, $0)

1. **Terraform CLI**: install from the official HashiCorp downloads page (https://developer.hashicorp.com/terraform/install). Check it works:
   ```bash
   terraform -version
   ```
2. **Amazon Web Services CLI**: install from https://aws.amazon.com/cli/, then sign your computer in:
   ```bash
   aws configure
   ```
   Enter your access key, secret key, and a default region (for example `us-east-1`).
   Tip: use an IAM user or role for practice, not your root account.
3. **An Amazon Web Services account**: a new free-tier account is perfect for practice.
4. **Any code editor**: Visual Studio Code is a popular free choice.

---

## Step-by-step

### 1. Get the files

Clone this repository (or download it), then open a terminal in this folder:

```bash
cd terraform-aws-vpc-from-scratch
```

### 2. `terraform init`: download the provider

```bash
terraform init
```

Terraform downloads the official Amazon Web Services provider (`hashicorp/aws`, version 5) into a hidden `.terraform/` folder. You only need to do this once per project.

### 3. `terraform plan`: preview safely

```bash
terraform plan
```

Nothing is created yet. Terraform shows exactly what it **would** build. You should see:

```
Plan: 5 to add, 0 to change, 0 to destroy.
```

(1 VPC + 1 subnet + 1 Internet Gateway + 1 route table + 1 association = 5.)

### 4. `terraform apply`: build it

```bash
terraform apply
```

Terraform shows the plan again and asks you to confirm. Type `yes`. In a few seconds you'll see the outputs, something like:

```
Outputs:

internet_gateway_id = "igw-0abc123..."
public_subnet_id    = "subnet-0abc123..."
vpc_id              = "vpc-0abc123..."
```

### 5. Check it in the console

1. Sign in to the Amazon Web Services console.
2. Make sure the region in the top-right corner matches your region (default **US East (N. Virginia)**, `us-east-1`).
3. Open the **VPC** service and look at:
   - **Your VPCs**: find `cloudtalklab-vpc-demo-vpc` with `10.0.0.0/16`
   - **Subnets**: find `cloudtalklab-vpc-demo-public-subnet` with `10.0.1.0/24`
   - **Internet gateways**: find `cloudtalklab-vpc-demo-igw`, attached to your VPC
   - **Route tables**: open `cloudtalklab-vpc-demo-public-rt` and check the route `0.0.0.0/0 -> igw-...`

You can also print the outputs again at any time:

```bash
terraform output
```

### 6. `terraform destroy`: clean up

```bash
terraform destroy
```

Type `yes` to confirm. Terraform removes everything it created, so nothing is left behind.

---

## Cost note

A basic VPC, subnet, Internet Gateway, and route table have **no hourly charge**, so this exercise costs **$0**.
Charges start only if you add paid things later (for example a NAT gateway, a running server, or a public IPv4 address in use).
**Always run `terraform destroy` when you're done practicing.**

---

## Try it yourself (practice exercise)

Make small changes and use `terraform plan` to see what Terraform would do **before** anything changes.

**Exercise A: change a tag**

1. In `variables.tf`, change the `project_name` default from `"cloudtalklab-vpc-demo"` to `"my-practice-vpc"`.
2. Run `terraform plan`.
3. Notice the plan says resources will be **updated in-place** (`~`), not destroyed. Changing a tag is safe.

**Exercise B: add a second subnet**

1. Add this to the bottom of `main.tf`:

   ```hcl
   resource "aws_subnet" "private" {
     vpc_id     = aws_vpc.main.id
     cidr_block = "10.0.2.0/24"

     tags = {
       Name = "${var.project_name}-private-subnet"
     }
   }
   ```

2. Run `terraform plan`. You should see `Plan: 1 to add`.
3. Question: why is this subnet "private"? (Hint: it is **not** linked to the route table that points to the Internet Gateway.)
4. Run `terraform apply` to build it, check it in the console, then `terraform destroy` to clean up.

**Bonus:** override a variable without editing any file:

```bash
terraform plan -var="public_subnet_cidr=10.0.5.0/24"
```

---

## Quick reference: the 4 core commands

| Command | What it does |
|---|---|
| `terraform init` | Download the provider (once per project) |
| `terraform plan` | Preview what will change. Safe, changes nothing |
| `terraform apply` | Build it (type `yes` to confirm) |
| `terraform destroy` | Remove everything this project created |

**The flow:** blueprint -> preview -> build -> clean up.

---

## Troubleshooting

- **`No valid credential sources found`**: run `aws configure` again and check your access key and secret key.
- **`UnauthorizedOperation`**: your user needs permission to create VPC resources (for practice, the managed `AmazonVPCFullAccess` policy works).
- **I can't see my VPC in the console**: check that the console region matches `var.region` (default `us-east-1`).

---

Made by Cloud Talk Lab. Watch the matching video walkthrough on the Cloud Talk Lab YouTube channel.

---

## Part 2: Terraform Modules for Absolute Beginners (Hands-On)

Ready for the next step? Open the [`part2-modules/`](./part2-modules/) folder to turn this VPC into your own reusable local Terraform module (`modules/simple-vpc/`), call it twice for `dev_vpc` and `prod_vpc`, and run `terraform init`, `plan`, `apply`, and `destroy` at $0 cost.
