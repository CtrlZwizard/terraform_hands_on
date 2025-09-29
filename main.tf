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

resource "aws_instance" "My_tfserver" {
  ami           = "ami-015cbce10f839bd0c"
  instance_type = "t3.small"
    tags = {
    Name = "terraform-server"
  }
}
