# API Gateway Outputs
output "api_gateway_id" {
  description = "ID of the API Gateway"
  value       = aws_api_gateway_rest_api.advanced_deployment_api.id
}

output "api_gateway_name" {
  description = "Name of the API Gateway"
  value       = aws_api_gateway_rest_api.advanced_deployment_api.name
}

output "api_gateway_arn" {
  description = "ARN of the API Gateway"
  value       = aws_api_gateway_rest_api.advanced_deployment_api.arn
}

output "api_gateway_execution_arn" {
  description = "Execution ARN of the API Gateway"
  value       = aws_api_gateway_rest_api.advanced_deployment_api.execution_arn
}

# Production Stage Outputs
output "production_stage_url" {
  description = "URL of the production stage"
  value       = "https://${aws_api_gateway_rest_api.advanced_deployment_api.id}.execute-api.${data.aws_region.current.name}.amazonaws.com/${aws_api_gateway_stage.production_stage.stage_name}"
}

output "production_stage_name" {
  description = "Name of the production stage"
  value       = aws_api_gateway_stage.production_stage.stage_name
}

output "production_stage_arn" {
  description = "ARN of the production stage"
  value       = aws_api_gateway_stage.production_stage.arn
}

# Staging Stage Outputs
output "staging_stage_url" {
  description = "URL of the staging stage"
  value       = "https://${aws_api_gateway_rest_api.advanced_deployment_api.id}.execute-api.${data.aws_region.current.name}.amazonaws.com/${aws_api_gateway_stage.staging_stage.stage_name}"
}

output "staging_stage_name" {
  description = "Name of the staging stage"
  value       = aws_api_gateway_stage.staging_stage.stage_name
}

output "staging_stage_arn" {
  description = "ARN of the staging stage"
  value       = aws_api_gateway_stage.staging_stage.arn
}
