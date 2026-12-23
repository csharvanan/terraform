module "aws_bucket_1" {
    source = "./modules/s3" 
    bucket_name = "terraform-module-bucket-practice" 
}

module "aws_bucket_2" {
    source = "./modules/s3" 
    bucket_name = "terraform-module-bucket-practice2" 
}

module "aws_ec2_instance" {
    source        = "./modules/ec2"
    instance_type = "t3.micro"
    ami_id        = var.ami_id
}