
terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
    version = "~> 6.0"
    }
  }
}


provider "aws" {
  region = "ap-southeast-2"
 #region = "us-east-1" in free account not supporting as it works on default provided durign signup aws
}

resource "aws_instance" "example" {
  ami = "ami-051e7e5ff9c53105f" # Change the AMI 
  instance_type = "t3.micro"
}