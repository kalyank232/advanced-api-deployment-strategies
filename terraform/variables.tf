# General Configuration Variables
variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "advanced-api-deployment"
}

variable "default_tags" {
  description = "Default tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Project     = "advanced-api-deployment"
    ManagedBy   = "terraform"
  }
}

# API Gateway Configuration
variable "api_name" {
  description = "Name of the API Gateway"
  type        = string
  default     = "advanced-deployment-api"
}

variable "api_description" {
  description = "Description of the API Gateway"
  type        = string
  default     = "Advanced deployment patterns demo API"
}

variable "api_stage_name" {
  description = "Name of the API Gateway production stage"
  type        = string
  default     = "production"
}

variable "api_staging_stage_name" {
  description = "Name of the API Gateway staging stage"
  type        = string
  default     = "staging"
}

# Lambda Configuration
variable "lambda_runtime" {
  description = "Runtime for Lambda functions"
  type        = string
  default     = "python3.9"
}

variable "lambda_timeout" {
  description = "Timeout for Lambda functions in seconds"
  type        = number
  default     = 30
}

variable "lambda_memory_size" {
  description = "Memory size for Lambda functions in MB"
  type        = number
  default     = 128
}
