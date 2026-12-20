variable "aws_region" {
  description = "the region in which want to deploy"
  type = string
  default = "ap-southeast-2"
}



variable "ami_id" {
  description = "ami id for the ec2 instance"
  type = string
  default = "ami-051e7e5ff9c53105f"

}

variable "instance" {
   description = "ec2 instance size"
   type = string
   default = "t3.micro"
}

variable "availability_zone" {
  description = "specify the zone"
  type = string
  default = "ap-southeast-2c"
}
