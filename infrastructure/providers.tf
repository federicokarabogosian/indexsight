terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.5.0"
}

provider "aws" {
  region = var.aws_region
  
  default_tags {
    tags = {
      Project     = "IndexSight"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# Remote state configuration (uncomment and configure for team collaboration)
/*
terraform {
  backend "s3" {
    bucket         = "indexsight-tfstate"
    key            = "${var.environment}/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
*/
