terraform {
  required_providers {
    aws={
        source = "hashicorp"
        version = "5.56.1"
    }
  }
}

terraform {
  backend "s3" {
    bucket = "terra-backend-demo-bucket"
    key = "/prod/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform lock table"
    encrypt = true
  }
}

provider "aws" {
    region=var.aws_region
  
}

resource "aws_vpc" "main_vpc" {
    cidr_block=var.aws_vpc_cidr

    tags ={
        Name = "my-demo-vpc"
    }
  
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main_vpc.vpc_id
    tags = {
        Name = "my-igw"
    }
  
}

resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.main_vpc.vpc_id
    cidr_block = var.aws_private_subnet_cidr
    availability_zone = var.az1
    tag = {
        Name = "my-private-subnet"

    }
  
}

resource "aws_instance" "public_subnet" {
    vpc_id = aws_vpc.main_vpc.vpc_id
    cidr_block = var.aws_public_subnet_cidr
    map_public_ip_on_launch = true
    availability_zone = var.az1

    tags ={
        Name = "my-public-subnet"
    }
  
}

resource "aws_route_table" "my-rt" {
    vpc_id = aws_vpc.main_vpc.vpc_id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.gateway_id
    }

}

resource "aws_route_table_association" "rt-ass" {
    subnet_id = aws_subnet.public_subnet.subnet_id
    route_table_id = aws_route_table.my-rt.route_table_id
}

resource "aws_security_group" "bastion-sg" {
    vpc_id = aws_vpc.main_vpc.vpc_id
    name = "bastion-sg"

    ingress{
        decription = "SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_block = ["0.0.0.0/0"]

    egress{
        from_port = 0
        to_port = 0
        protocol ="-1"
        cidr_block = ["0.0.0.0/0"]
    }
    tag = {
        Name = "Bation-sg"
    }  
}


resource "aws_security_group" "ec2-sg" {
    vpc_id = aws_vpc.main_vpc.vpc_id
    Name = "private-ec2-sg"

    ingress {
        decription = "ssh from bastion"
        from_port = 22
        to_port = 22
        protocol ="tcp"
        aws_security_group = [aws_security_group.bastion-sg.id]

    }
    egress{
        from_port = 0
        to_port = 0
        protocol = "tcp"
        cidr_block = ["0.0.0.0/0"]
    }
    tags ={
        Name = "ec2-sg"
    }
 
}

resource "aws_instance" "bastion-ec2" {
    ami = var.aws_instance
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_security_group_ids = [aws_security_group.bastion-sg.id]

    tags ={
        Name = "Bastion-host"
    }
  
}

resource "aws_instance" "private-ec2" {
    ami = va n ss
  
}