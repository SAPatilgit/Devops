##VPC DEFAULT NETWORK
##CUSTOME SECURITY GRP (PORT 22 AND 80) 
## USER DATA SCRIPT TO INSTAL APACHE SERVER
## VARIABLE AND OUTPUT
##USER .TVARS TO INJECT VALUES
#SHOW PUBLIC IPS

terraform {
  required_providers{
    aws={
        source="hashicorp/aws"
        version="5.57"
    }
  }
}

provider "aws"{
    region = var.region
}



##security group

resource "aws_security_group" "my-sg" {
    name = "web-sg"

    ingress {
        description = "ssh"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        description = "HTTP"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

  
}

resource "aws_instance" "my-ec2" {
    ami= var.ami
    instance_type=var.instance_type
    key_name = var.key_name

    vpc_security_group_ids=[aws_security_group.my-sg]

    user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install httpd -y
    systemctl enable httpd
    systemctl start httpd
    echo "<h1> Welcome to Terraform apache webserver </h1>" >/var/www/html/index.html

    EOF

    tags ={
        Name="Terraform webserver"

    }
} 

