terraform {
  required_providers {
    aws={
      source = "hashicorp/aws"
      version = "5.56"
    }
  }
}

terraform {
  backend "s3" {
    bucket = "terraform-backend"
    region = "ap-south-1"
    key = "/prod/terraform.tfstate"
    dynamodb_table = "value"
    encrypt = true

  }
}

resource "aws_s3_bucket" "sample" {
  bucket = "demo-bucket by terraform"
  tags = {
    Name = "DemoBucket"  
  }
  
}

provider "aws" {
  region = "var.aws_region"
  
}

resource "aws_security_group" "ec2-sg" {
    name="terrafrom-ec2-sg"
    
    ingress {
        description = "SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress = {
        description = "HTTP"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }
    egress = {
        from_port = 0
        to_port = 0
        protocol = 0
        cidr_blocks = ["0.0.0.0/0"]

    }
    tags = {
      name = "ec2-sg"
    }
}

resource "aws_instance" "ec2-demo" {
  ami = var.ami.id
  instance_type = var.aws_instance
  key_name = var.key_pair_name
  vpc_security_group_ids = [aws_security_group.ec2-sg.id]

  tags = {
    Name= var.instance_name
  }
  
}

