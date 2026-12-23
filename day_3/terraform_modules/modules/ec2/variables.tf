variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "region" {
  description = "The AWS region where the EC2 instance will be created"
  type        = string
  default     = "ap-southeast-2"
}

variable "name_tag" {
  description = "The Name tag for the EC2 instance"
  type        = string
  default     = "terraform_ec2_instance"
}