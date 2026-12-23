terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_s3_bucket" "s3_aws_create_bucket" {

  bucket = "my-tf-practice-bucket-testing-day1"
  
}