resource "aws_security_group" "mikroways_sg" {
  name        = "mikroways-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["${var.my_ip}/32"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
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
    Name         = "mikroways-sg"
    Organization = "Mikroways"
  }
}

resource "aws_key_pair" "mikroways_key" {
  key_name   = "mikroways-key"
  public_key = file(var.public_key_path)

  tags = {
    Organization = "Mikroways"
  }
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "mikroways_instance" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [aws_security_group.mikroways_sg.id]
  key_name                    = aws_key_pair.mikroways_key.key_name
  associate_public_ip_address = true

  tags = {
    Name         = "mikroways-ec2"
    Organization = "Mikroways"
  }
}
