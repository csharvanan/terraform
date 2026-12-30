output "name" {
  value = aws_instance.ec2_instance.tags["Name"]
}
