
resource "aws_instance" "ec2_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type
  region       = var.region

  tags = {
    Name = var.name_tag
  }
}

resource "aws_s3_bucket" "s3_aws_create_bucket" {
  bucket = var.bucket_name
}

