variable "function_name" {
  description = "A unique name for your Lambda Function"
  type        = string
}

variable "description" {
  description = "Description of what your Lambda Function does"
  type        = string
  default     = ""
}

variable "handler" {
  description = "The function entrypoint in your code"
  type        = string
}

variable "runtime" {
  description = "The runtime environment for the Lambda function"
  type        = string
  default     = "java11"
}

variable "memory_size" {
  description = "Amount of memory in MB your Lambda Function can use at runtime"
  type        = number
  default     = 128
  
  validation {
    condition     = var.memory_size >= 128 && var.memory_size <= 10240 && floor(var.memory_size) == var.memory_size && var.memory_size % 64 == 0
    error_message = "Memory size must be a multiple of 64MB between 128MB and 10240MB."
  }
}

variable "timeout" {
  description = "The amount of time your Lambda Function has to run in seconds"
  type        = number
  default     = 3
  
  validation {
    condition     = var.timeout > 0 && var.timeout <= 900
    error_message = "Timeout must be between 1 and 900 seconds."
  }
}

variable "environment_variables" {
  description = "A map of environment variables to pass to the Lambda function"
  type        = map(string)
  default     = {}
}

variable "tracing_mode" {
  description = "Can be either PassThrough or Active"
  type        = string
  default     = "PassThrough"
  
  validation {
    condition     = contains(["PassThrough", "Active"], var.tracing_mode)
    error_message = "Tracing mode must be either 'PassThrough' or 'Active'."
  }
}

variable "log_retention_days" {
  description = "Number of days to retain logs in CloudWatch"
  type        = number
  default     = 14
}

variable "filename" {
  description = "The path to the function's deployment package within the local filesystem. If defined, S3 bucket-related variables must not be used."
  type        = string
  default     = ""
}

variable "s3_bucket" {
  description = "The S3 bucket location containing the function's deployment package."
  type        = string
  default     = ""
}

variable "s3_key" {
  description = "The S3 key of an object containing the function's deployment package."
  type        = string
  default     = ""
}

variable "s3_object_version" {
  description = "The object version of the function's deployment package."
  type        = string
  default     = ""
}

variable "source_code_hash" {
  description = "Used to trigger updates when the deployment package is updated."
  type        = string
  default     = ""
}

variable "enable_xray" {
  description = "Enable X-Ray tracing for the Lambda function"
  type        = bool
  default     = false
}

variable "additional_policy_arns" {
  description = "List of additional IAM policy ARNs to attach to the Lambda function's role"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "A map of tags to assign to the resources"
  type        = map(string)
  default     = {}
}

# Outputs
output "function_arn" {
  description = "The ARN of the Lambda function"
  value       = aws_lambda_function.function.arn
}

output "function_name" {
  description = "The name of the Lambda function"
  value       = aws_lambda_function.function.function_name
}

output "invoke_arn" {
  description = "The ARN to be used for invoking Lambda Function from API Gateway"
  value       = aws_lambda_function.function.invoke_arn
}

output "role_arn" {
  description = "The ARN of the IAM role created for the Lambda function"
  value       = aws_iam_role.lambda_exec.arn
}
