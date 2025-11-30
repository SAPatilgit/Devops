output "public_ip" {
    value = aws_instance.my-ec2.public_ip
  
}

output "public_dns" {
    value = aws_instance.webserver.public_dns
  
}