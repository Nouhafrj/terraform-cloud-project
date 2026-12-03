
# Terraform AWS Cloud Infrastructure with CI/CD

## 1. Project Overview

This project aims to design and automate a highly available AWS cloud infrastructure using Terraform and GitHub Actions.

The infrastructure follows a modular architecture and supports three environments: Development, Test, and Production.

## 2. AWS Architecture

The infrastructure includes:

- One VPC distributed across two Availability Zones.
- Two public subnets.
- Two private application subnets.
- Internet Gateway.
- NAT Gateway for private subnet internet access.
- Application Load Balancer (ALB).
- EC2 Launch Template.
- Auto Scaling Group (ASG).
- Amazon RDS MySQL database.
- Amazon S3 storage bucket.
- Security Groups and IAM roles.

## 3. Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Git and GitHub
- GitHub Actions
- Amazon VPC
- Amazon EC2
- Elastic Load Balancing
- Amazon RDS
- Amazon S3
- AWS IAM

## 4. Project Structure

```text
terraform-cloud-project/
├── modules/
│   ├── network/
│   ├── security/
│   ├── load-balancer/
│   ├── compute/
│   ├── database/
│   └── storage/
├── environments/
│   ├── dev/
│   ├── test/
│   └── prod/
├── docs/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── backend.tf.example
├── README.md
└── .gitignore
```

Each module contains its own Terraform configuration, variables, outputs, provider requirements, and documentation.

## 5. Security

Security measures implemented in this project include:

- RDS is configured as a private database.
- Database traffic is allowed only from the application security group.
- Application traffic is accepted only from the ALB security group.
- S3 public access is blocked.
- S3 server-side encryption is enabled.
- S3 bucket versioning is enabled.
- Database passwords are managed through sensitive Terraform variables.
- EC2 uses an IAM instance profile with no unnecessary permissions.
- Common AWS resource tags are configured through provider default tags.

## 6. CI/CD Pipeline

GitHub Actions is used to automate Terraform validation.

The current pipeline includes:

1. Repository checkout.
2. Terraform installation.
3. Terraform formatting check.
4. Terraform initialization without a remote backend.
5. Terraform configuration validation.
6. Terraform plan step.

**Note:** The current workflow does not yet provide a verified AWS deployment. The plan step may fail because AWS credentials are not configured in GitHub Actions, and its errors are currently allowed to continue.

## 7. Terraform Backend

A remote S3 backend is planned for centralized Terraform state management.

The intended configuration includes:

- S3 state storage.
- Server-side encryption.
- Bucket versioning.
- State locking using `use_lockfile`.
- Separate state files for each environment.

The backend bucket must be created and configured before enabling the remote backend.

See `docs/backend-setup.md` for details.

## 8. Environments

Three environments are prepared:

| Environment | VPC CIDR |
|---|---|
| Development | 10.20.0.0/16 |
| Test | 10.30.0.0/16 |
| Production | 10.40.0.0/16 |

Each environment has a separate example variables file under `environments/`.

## 9. Terraform Usage

### Initialize Terraform

```powershell
terraform init
```

### Format the configuration

```powershell
terraform fmt -recursive
```

### Validate the configuration

```powershell
terraform validate
```

### Review the deployment plan

For Development:

```powershell
terraform plan -var-file="environments/dev/terraform.tfvars"
```

For Test:

```powershell
terraform plan -var-file="environments/test/terraform.tfvars"
```

For Production:

```powershell
terraform plan -var-file="environments/prod/terraform.tfvars"
```

Before using these commands, create the corresponding `.tfvars` files from the provided `.tfvars.example` files and configure the required sensitive variables securely.

## 10. Deployment and Cleanup

The infrastructure has not yet been deployed to AWS.

Before deployment:

- Configure AWS authentication.
- Verify the AMI and AWS resource availability.
- Configure the remote backend.
- Review the estimated AWS costs.
- Validate the Terraform plan.

After testing, infrastructure resources should be destroyed when they are no longer needed.

```powershell
terraform destroy
```

## 11. Current Limitations

- The remote S3 backend is documented but not activated.
- AWS infrastructure deployment and live testing remain pending.
- GitHub Actions does not yet have configured AWS authentication.
- CI/CD deployment approval and production protection remain to be implemented.
- The RDS database currently uses the private application subnets.

## 12. Project Status

The modular Terraform configuration has been created and validated locally.

The project includes network, security, load balancing, compute, database, and storage modules, as well as environment examples and a GitHub Actions workflow.

AWS deployment, remote state activation, and end-to-end infrastructure testing are the remaining major tasks.
