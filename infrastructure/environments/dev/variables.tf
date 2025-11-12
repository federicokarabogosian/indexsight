variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "lambda_version" {
  description = "Version of the Lambda function to deploy"
  type        = string
  default     = "v0.1.0"
}

# Common tags to be applied to all resources
locals {
  common_tags = {
    Project     = "IndexSight"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Outputs for other modules to reference
output "document_processor_arn" {
  value = module.document_processor.function_arn
}

output "data_api_arn" {
  value = module.data_api.function_arn
}

output "api_gateway_url" {
  value = module.api_gateway.api_url
}

output "s3_bucket_name" {
  value = module.s3.bucket_name
}

output "dynamodb_table_name" {
  value = module.dynamodb.table_name
}
