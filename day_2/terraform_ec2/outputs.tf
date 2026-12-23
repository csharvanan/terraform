output "bucket_creating" {
  value = aws_s3_bucket.s3_aws_create_bucket.bucket
}

output "ec2_instance_id" {
  value = aws_instance.ec2_instance.id
}

output "ec2_instance_public_ip" {
  value = aws_instance.ec2_instance.public_ip
}

output "ec2_instance_private_ip" {
  value = aws_instance.ec2_instance.private_ip
}

output "ec2-instance-name" {
  value = aws_instance.ec2_instance.tags["Name"]
}