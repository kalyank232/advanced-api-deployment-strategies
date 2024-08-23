# Get current AWS account ID and region
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# Generate random suffix for unique resource names
resource "random_id" "suffix" {
  byte_length = 3
}

locals {
  # Common naming convention
  resource_suffix = random_id.suffix.hex
  common_name     = "${var.project_name}-${local.resource_suffix}"
  
  # Lambda function names with suffix
  blue_function_name  = "${var.blue_function_name}-${local.resource_suffix}"
  green_function_name = "${var.green_function_name}-${local.resource_suffix}"
  
  # API Gateway name with suffix
  api_name = "${var.api_name}-${local.resource_suffix}"
  
  # Common tags
  common_tags = merge(var.default_tags, {
    Name = local.common_name
  })
}

# IAM Role for Lambda Functions
resource "aws_iam_role" "lambda_execution_role" {
  name = "lambda-execution-role-${local.resource_suffix}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })

  tags = local.common_tags
}
