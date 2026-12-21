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
}


resource "aws_instance" "mahi" {
  ami = var.ami_id_value
  instance_type = var.instance_type
}
