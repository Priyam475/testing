provider "aws" {
  region = "ap-south-1"
}

# 1. NETWORK
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.rt.id
}

# 2. SECURITY GROUP (Corrected formatting)
resource "aws_security_group" "multi_app_sg" {
  name   = "multi-app-sg"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 3. INSTANCE 1: FLASK BACKEND
resource "aws_instance" "flask_server" {
  ami                    = "ami-03bb6d83c60fc5f7c"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.multi_app_sg.id]

  user_data = <<-EOT
              #!/bin/bash
              sudo apt-get update -y
              sudo apt-get install -y python3-pip git
              EOT

  tags = { Name = "Flask-Backend-Server" }
}

# 4. INSTANCE 2: EXPRESS FRONTEND
resource "aws_instance" "express_server" {
  ami                    = "ami-03bb6d83c60fc5f7c"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.multi_app_sg.id]

  user_data = <<-EOT
              #!/bin/bash
              sudo apt-get update -y
              sudo apt-get install -y nodejs npm git
              EOT

  tags = { Name = "Express-Frontend-Server" }
}

# 5. OUTPUTS
output "flask_ip" { value = aws_instance.flask_server.public_ip }
output "express_ip" { value = aws_instance.express_server.public_ip }
