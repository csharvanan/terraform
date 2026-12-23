module "aws_bucket_1" {
    source = "./modules/s3" 
    bucket_name = "terraform-module-bucket-practice" 
}

module "aws_bucket_2" {
    source = "./modules/s3" 
    bucket_name = "terraform-module-bucket-practice2" 
}