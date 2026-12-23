variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "ap-southeast-2"
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string
}
