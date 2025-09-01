#aws-key
resource "aws_key_pair" "key_pair" {
  key_name   = "${var.env}-new-key"
  public_key = file("infra-app/my-key-ec2.pub")
}

#vpc
resource "aws_default_vpc" "my-vpc" {
}

#security group
resource "aws_security_group" "my-sg-11" {
  name        = "my-sg-11-${var.env}"
  description = "Allow SSH and HTTP and flask"
  vpc_id      = aws_default_vpc.my-vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH access"
  }
  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP access"
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "flask access"
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all outbound access"
  }

  tags = {
    Name = "my-sg-11"
  }
}


resource "aws_instance" "my-ec2" {
  count = var.instance_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.key_pair.key_name
  vpc_security_group_ids = [aws_security_group.my-sg-11.id]


  root_block_device {
    volume_size = var.volume_size
    volume_type = "gp3"
  }

  tags = {
    Name = "${var.env}-ec2-instance"
  }
}
