variable "ami_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "The instance type for the EC2 instance"
  type        = string
}

variable "region" {
  description = "The AWS region where the resources will be created"
  type        = string
}

variable "name_tag" {
  description = "The Name tag for the EC2 instance"
  type        = string
}