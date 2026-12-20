
terraform {
  required_providers {
    aws = {
        version = "~> 6.0"
        source = "hashicorp/aws"
    }
  }
}


provider "aws" {
  
  region = var.aws_region
}

resource "aws_instance" "mahi" {
  
  ami = var.ami_id
  instance_type = var.instance
  availability_zone = var.availability_zone
}


output "public_ip" {
  description = "Public ip address "
  value = aws_instance.mahi.public_ip
}

output "zone" {
  value = aws_instance.mahi.availability_zone
}
