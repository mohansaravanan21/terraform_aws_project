# Terraform AWS ALB Example

This repository contains Terraform code to provision a highly-available AWS infrastructure with the following components:

- VPC with public and private subnets
- Internet Gateway
- Route Tables
- Security Groups
- Two EC2 instances (web servers) in public subnets
- Application Load Balancer (ALB) forwarding HTTP traffic to the EC2 instances on port 8000
- User data scripts to serve a custom HTML welcome page via Python HTTP server

## Architecture Overview

```
                +---------------------+
                |   Internet Gateway  |
                +----------+----------+
                           |
                    +------v------+
                    |    ALB      |  (HTTP:80)
                    +------+------+ 
                           |
         +-----------------+-----------------+
         |                                   |
+--------v--------+                 +--------v--------+
|   EC2 Web 1     |                 |   EC2 Web 2     |
| (Python HTTP)   |                 | (Python HTTP)   |
+-----------------+                 +-----------------+
         |                                   |
+--------v--------+                 +--------v--------+
| Public Subnet 1 |                 | Public Subnet 2 |
+-----------------+                 +-----------------+
         |                                   |
         +-----------------+-----------------+
                           |
                        +--v--+
                        | VPC |
                        +-----+
```

## Features

- **VPC**: Custom CIDR, with public and private subnets across two AZs.
- **Internet Gateway**: For public subnet internet access.
- **Route Tables**: Public subnets route 0.0.0.0/0 via IGW.
- **Security Groups**: Allow HTTP (80, 8000) and SSH (22) from anywhere.
- **EC2 Instances**: Each runs a Python HTTP server on port 8000, serving a custom HTML page.
- **ALB**: Listens on port 80, forwards to target group (port 8000 on EC2s).
- **Outputs**: ALB DNS name for easy access.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) v1.0+
- AWS CLI configured with appropriate credentials
- An AWS account with permissions to create VPC, EC2, ALB, etc.

## Usage

1. **Clone the repository**

   ```bash
   git clone https://github.com/mohansaravanan21/terraform_aws_project.git
   cd terraform_aws_project
   ```

2. **Initialize Terraform**

   ```bash
   terraform init
   ```

3. **Review and (optionally) customize variables**

   Edit `variables.tf` to change region, VPC/subnet CIDRs, instance type, AMI, etc.

4. **Plan the deployment**

   ```bash
   terraform plan
   ```

5. **Apply the configuration**

   ```bash
   terraform apply
   ```

   Type `yes` when prompted.

6. **Access the Application**

   After apply completes, Terraform will output the ALB DNS name:

   ```
   load_balancer_dns = myALB-1234567890.eu-north-1.elb.amazonaws.com
   ```

   Open `http://<load_balancer_dns>` in your browser. You should see the custom welcome page from one of the servers. Refresh to see load balancing in action.

## File Structure

- `main.tf` – (empty, for future use or root module)
- `provider.tf` – AWS provider configuration
- `variables.tf` – Input variables (region, CIDRs, etc.)
- `vpc.tf` – VPC resource
- `subnets.tf` – Public and private subnets
- `internet_gateway.tf` – IGW resource
- `route_tables.tf` – Route tables and associations
- `security_groups.tf` – Security group and rules
- `instances.tf` – EC2 instance definitions
- `alb.tf` – Application Load Balancer, target group, listener, and attachments
- `output.tf` – Outputs (ALB DNS)
- `userdata1.sh`, `userdata2.sh` – User data scripts for EC2s

## Customization

- **AMI**: The default AMI is for Ubuntu in `eu-north-1`. Change `ami_id` in `variables.tf` for other regions or OS.
- **Instance Type**: Change `instance_type` in `variables.tf`.
- **Subnets/AZs**: Adjust `public_subnet_cidrs`, `private_subnet_cidrs`, and `availability_zones` as needed.

## Clean Up

To destroy all resources created by this project:

```bash
terraform destroy
```

## Notes

- The EC2 user data scripts start a Python HTTP server on port 8000 and serve a custom HTML page.
- Security group allows HTTP (80, 8000) and SSH (22) from anywhere. Restrict as needed for production.
- The ALB listens on port 80 and forwards to the EC2s on port 8000.

## License

This project is open source and available under the [MIT License](LICENSE).
