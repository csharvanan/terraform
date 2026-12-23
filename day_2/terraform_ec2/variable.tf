variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
  default     = "my-tf-practice-bucket-testing-3"
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
}

variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "name_tag" {
  description = "The Name tag for the EC2 instance"
  type        = string
}