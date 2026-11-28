terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "state_bucket" {
  source = "../modules/s3"

  bucket_name = var.bucket_name

  tags = {
    Project     = "Terraform Modular Project"
    Environment = "bootstrap"
  }
}