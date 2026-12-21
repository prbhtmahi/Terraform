module "e2_instance" {
  source = "./modules/ec2"

  ami_id_value  = "ami-051e7e5ff9c53105f"
  instance_type = "t3.micro"
}


output "public_ip" {
  value = module.e2_instance.public_ip
}
