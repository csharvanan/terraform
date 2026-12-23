terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }


# Uncomment the below block to enable remote state management using S3 and DynamoDB

backend "s3" {
  bucket         = "my-terraform-state-bucket-practice-bucket"
  key            = "terraform/terraform.tfstate"
  region         = "ap-southeast-2"
  use_lockfile   = true
  encrypt        = true
  }

}


provider "aws" {
  region = "ap-southeast-2"
}