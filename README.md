# AWS Lambda Creation Using Terraform

## Project Overview

This project demonstrates how to create and deploy an AWS Lambda function using Terraform.

AWS Lambda is a serverless compute service that allows you to run code without managing servers.

Terraform is used to provision and manage the required AWS infrastructure.

## Architecture

- AWS Lambda – Executes the Python function.
- IAM Role – Provides permissions to Lambda.
- Terraform – Creates and manages AWS resources.

## Technologies Used

- AWS
- AWS Lambda
- IAM
- Terraform
- Python

## Project Structure

```text
lambda-terraform/
├── main.tf
├── provider.tf
├── variables.tf
├── lambda_function.py
├── outputs.tf
├── .gitignore
└── README.md
```

## Prerequisites

Before starting, make sure you have:

- An AWS account.
- Terraform installed.
- AWS CLI installed and configured.
- Basic knowledge of Terraform and Python.
- Appropriate AWS IAM permissions.

## Deployment Steps

### 1. Clone the repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd lambda-terraform
```

### 2. Initialize Terraform

```bash
terraform init
```

This downloads the required Terraform providers.

### 3. Validate the configuration

```bash
terraform validate
```

### 4. Review the execution plan

```bash
terraform plan
```

This displays the AWS resources Terraform plans to create.

### 5. Create AWS resources

```bash
terraform apply
```

Review the plan and type `yes` when prompted.

### 6. Test the Lambda function

Use the AWS Management Console to open your Lambda function and test it with a sample event.

## Terraform Commands

| Command | Description |
|---|---|
| `terraform init` | Initialize the project |
| `terraform fmt` | Format Terraform files |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure changes |
| `terraform apply` | Create or update resources |
| `terraform destroy` | Delete Terraform-managed resources |

## Cleanup

To avoid unnecessary AWS charges, delete the resources when you finish practising:

```bash
terraform destroy
```

Review the resources Terraform proposes to delete before confirming.

## Important Notes

- Never upload AWS access keys or secret keys to GitHub.
- Do not commit Terraform state files.
- Keep `.terraform/` and `*.tfstate*` in `.gitignore`.
- Commit `.terraform.lock.hcl` to maintain consistent provider versions.
- Review AWS pricing before creating resources.

## Learning Outcome

After completing this project, you will understand:

- How to create an AWS Lambda function using Terraform.
- How to configure IAM permissions.
- How to deploy serverless infrastructure.
- How to manage AWS resources using Infrastructure as Code.
