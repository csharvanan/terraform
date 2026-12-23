
resource "aws_s3_bucket" "s3_aws_create_bucket" {
  bucket = var.bucket_name

  lifecycle {
    prevent_destroy = true
  }

  tags = {
    Name = var.bucket_name
  }
}

#Dynamo Table for Terraform State Locking
resource "aws_dynamodb_table" "terraform_state_locking" { 
  name         = "terraform-state-locking"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "terraform-state-locking"
  }
}

resource "aws_s3_bucket" "s3_aws_create_bucket_2" {
  bucket = var.bucket_name_2
}