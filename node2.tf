
resource "aws_security_group" "ssh_access" {
  name        = "allow-ssh-all"
  description = "Allow SSH access from any IP"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow-ssh-all"
  }
}

resource "aws_instance" "node1" {
  ami                    = "ami-08e3b3155fc937a94"
  instance_type          = "t2.micro"
  key_name               = "yogeshpem"
  vpc_security_group_ids = [aws_security_group.ssh_access.id]

  tags = {
    Name = "node1"
  }
}

