variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
  default     = "my-tf-practice-bucket-testing-2"
}

variable "region" {
  type = string
  default = "ap-southeast-2" 
}