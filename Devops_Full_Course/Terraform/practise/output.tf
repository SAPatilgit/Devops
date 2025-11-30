output "public_ip" {
    value = aws_instance.ec2-demo.public_ip
  
}
output "instance_id" {
    value = aws_instance.ec2-demo.id
  
}