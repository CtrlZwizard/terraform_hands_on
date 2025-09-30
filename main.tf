terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.13.0"
    }
  }
}

provider "aws" {
  profile = "default"
  region  = "eu-central-1"
}
resource "aws_security_group" "instance" {
  name = "terraform-server-instance"
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "My_tfserver" {
  ami                         = "ami-015cbce10f839bd0c"
  instance_type               = "t3.small"
  vpc_security_group_ids      = [aws_security_group.instance.id]
  user_data                   = <<-EOF
              #!/bin/bash
              echo "Hello, World" > index.html
              nohup busybox httpd -f -p 8080 &
              EOF
  user_data_replace_on_change = true
  tags = {
    Name = "terraform-server"
  }
}
