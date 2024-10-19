# Infrastructure as Code for Advanced API Gateway Deployment Strategies

This directory contains Infrastructure as Code (IaC) implementations for the recipe "Advanced API Gateway Deployment Strategies".

## Available Implementations

- **CloudFormation**: AWS native infrastructure as code (YAML)
- **CDK TypeScript**: AWS Cloud Development Kit (TypeScript)
- **CDK Python**: AWS Cloud Development Kit (Python)
- **Terraform**: Multi-cloud infrastructure as code
- **Scripts**: Bash deployment and cleanup scripts

## Prerequisites

- AWS CLI v2 installed and configured
- Appropriate AWS permissions for:
  - API Gateway (full access)
  - Lambda (full access)
  - CloudWatch (alarms and metrics)
  - IAM (role creation and policy attachment)
  - Route 53 (if using custom domains)
- Node.js 18+ (for CDK TypeScript)
- Python 3.8+ (for CDK Python)
- Terraform 1.0+ (for Terraform implementation)
- Estimated cost: $10-20 for testing environment

> **Note**: This recipe implements advanced API Gateway features including canary deployments which may incur additional charges beyond basic API Gateway usage.

## Architecture Overview

This infrastructure implements:

- **Blue-Green Deployment**: Two identical environments (Blue/Green) with instant switchover capability
- **Canary Releases**: Gradual traffic shifting (10% → 25% → 50% → 100%) with automated monitoring
- **Lambda Backend**: Separate functions for Blue and Green environments
- **CloudWatch Monitoring**: Automated alarms for error rates and latency
- **API Gateway Stages**: Production and staging environments with different configurations

## Quick Start

### Using CloudFormation (AWS)

```bash
# Deploy the stack
aws cloudformation create-stack \
    --stack-name advanced-api-deployment-stack \
    --template-body file://cloudformation.yaml \
    --capabilities CAPABILITY_IAM \
    --parameters ParameterKey=ProjectName,ParameterValue=my-api-project

# Monitor deployment progress
aws cloudformation describe-stacks \
    --stack-name advanced-api-deployment-stack \
    --query 'Stacks[0].StackStatus'

# Get API endpoint
aws cloudformation describe-stacks \
    --stack-name advanced-api-deployment-stack \
    --query 'Stacks[0].Outputs[?OutputKey==`ApiEndpoint`].OutputValue' \
    --output text
```

### Using CDK TypeScript (AWS)

```bash
# Navigate to CDK TypeScript directory
cd cdk-typescript/

# Install dependencies
npm install

# Bootstrap CDK (first time only)
cdk bootstrap

# Review deployment plan
cdk diff

# Deploy the stack
cdk deploy --require-approval never

# Get stack outputs
cdk ls --long
```

### Using CDK Python (AWS)

```bash
# Navigate to CDK Python directory
cd cdk-python/

# Create virtual environment (recommended)
python3 -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Bootstrap CDK (first time only)
cdk bootstrap

# Review deployment plan
cdk diff

# Deploy the stack
cdk deploy --require-approval never

# Get stack outputs
cdk ls --long
```

### Using Terraform

```bash
# Navigate to Terraform directory
cd terraform/

# Initialize Terraform
terraform init

# Review deployment plan
terraform plan

# Apply the configuration
terraform apply

# Get outputs
terraform output
```

### Using Bash Scripts

```bash
# Make scripts executable
chmod +x scripts/deploy.sh scripts/destroy.sh

# Deploy infrastructure
./scripts/deploy.sh

# Follow the interactive prompts for configuration
# The script will create all resources and provide endpoint URLs

# To clean up later
./scripts/destroy.sh
```
