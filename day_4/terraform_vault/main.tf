
resource "aws_instance" "ec2_instance" {
  ami           = data.vault_kv_secret_v2.ec2.data["ami"]
  instance_type = var.instance_type
  region        = var.region

  tags = {
    Name = var.name_tag
  }
}