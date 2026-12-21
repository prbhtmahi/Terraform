output "instance_id" {
  value = aws_instance.mahi.id
  
}

output "public_ip" {
  value = aws_instance.mahi.public_ip
}
