module "document_processor" {
  source = "../../modules/lambda"
  
  function_name = "indexsight-document-processor-dev"
  handler       = "com.indexsight.processor.handler.DocumentProcessor::handleRequest"
  runtime       = "java21"
  memory_size   = 1024
  timeout       = 300
  
  environment_variables = {
    PROCESSED_BUCKET = module.s3.processed_bucket_name
    DYNAMODB_TABLE   = module.dynamodb.table_name
  }
  
  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = "document-processor/${var.lambda_version}/document-processor-${var.lambda_version}.jar"
}

module "data_api" {
  source = "../../modules/lambda"
  
  function_name = "indexsight-data-api-dev"
  handler       = "com.indexsight.api.handler.ApiHandler::handleRequest"
  runtime       = "java21"
  memory_size   = 512
  timeout       = 30
  
  environment_variables = {
    DYNAMODB_TABLE = module.dynamodb.table_name
  }
  
  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = "data-api/${var.lambda_version}/data-api-${var.lambda_version}.jar"
}

module "api_gateway" {
  source = "../../modules/api-gateway"
  
  name           = "indexsight-api-dev"
  lambda_arn     = module.data_api.function_arn
  lambda_name    = module.data_api.function_name
  stage_name     = "dev"
  log_retention  = 7
}

module "s3" {
  source = "../../modules/s3"
  
  environment = "dev"
  bucket_name = "indexsight-documents-dev-${data.aws_caller_identity.current.account_id}"
}

module "dynamodb" {
  source = "../../modules/dynamodb"
  
  table_name = "indexsight-documents-dev"
  hash_key   = "documentId"
  range_key  = "extractionDate"
  
  attributes = [
    {
      name = "documentId"
      type = "S"
    },
    {
      name = "extractionDate"
      type = "S"
    }
  ]
  
  global_secondary_indexes = [
    {
      name               = "DocumentIdIndex"
      hash_key           = "documentId"
      projection_type    = "ALL"
      read_capacity     = 5
      write_capacity    = 5
    }
  ]
}

# S3 bucket for Lambda deployment packages
resource "aws_s3_bucket" "lambda_bucket" {
  bucket = "indexsight-lambda-deployments-${data.aws_caller_identity.current.account_id}"
  
  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_s3_bucket_versioning" "lambda_bucket" {
  bucket = aws_s3_bucket.lambda_bucket.id
  
  versioning_configuration {
    status = "Enabled"
  }
}

data "aws_caller_identity" "current" {}
