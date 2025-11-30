

variable "ami" {
    description = "Ami idi"
    type = string
  
}

variable "aws_instance" {
    type = string
    default = "t2.micro"
  
}
variable "aws_region" {
    type = string
  
}
variable "instance_name" {
    type = string

}
variable "key_pair_name" {
    type = string
  
}