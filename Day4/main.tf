terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
    version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "ajeet-s3-demo-20261223-987" # bucket name
    key = "dev/terraform.tfstate" # path inside bucket
    region = "ap-southeast-2"
    encrypt = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-southeast-2"
}


resource "aws_instance" "mahi" {
  
  ami = "ami-051e7e5ff9c53105f"
  instance_type = "t3.micro"
}


resource "aws_s3_bucket" "db" {
    bucket = "ajeet-s3-demo-20261223-987" # bucket name must be unique
  tags = {
    Name = "my s3 demo bucket"
  }
}

#below is used for bucket versioning , this required bucket id 
resource "aws_s3_bucket_versioning" "db_versioning" {
  bucket = aws_s3_bucket.db.id

  versioning_configuration {
    status = "Enabled"
  }
}




