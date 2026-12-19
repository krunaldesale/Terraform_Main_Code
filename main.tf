terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "node1" {
  #ami           = "ami-0af9569868786b23a"
  ami = "ami-0d95ab50794462f60"
  instance_type = "t3.micro"
  key_name      = "krunal"
  tags = {
    Name = "node1"
  }
}

/* resource "aws_instance" "node2" {
  ami           = "ami-0af9569868786b23a"
  instance_type = "t2.micro"
  key_name      = "yogeshpem"
  tags = {
    Name = "node2"
  }
} */
