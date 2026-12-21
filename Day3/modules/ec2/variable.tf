variable "ami_id_value" {
  description = "ami-id"
  type = string
#  default = "ami-051e7e5ff9c53105f"   will take this value during implementation of this module
}

variable "instance_type" {
  description = "instance_type"
  type = string
  #default = "t3.micro"
}
