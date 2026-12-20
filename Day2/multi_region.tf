
terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
    }
  }
}

provider "aws" {
    region = "ap-southeast-2" #defai;t region
  
}

provider "aws" {
  alias = "us-east"  # alias used for another region
  region = "us-east-1"
}

resource "aws_instance" "mahi" {
  #provider = aws.us-east # if we want to use another region

   ami = "ami-051e7e5ff9c53105f"
   instance_type = "t3.micro"
   availability_zone = "ap-southeast-2a" # for any specific zone
}
