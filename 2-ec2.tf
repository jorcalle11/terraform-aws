# get latest AMI for Ubuntu
data "aws_ami" "latest_ubuntu" {
  most_recent = true
  owners      = [var.amazon_ami_owner_id]

  filter {
    name   = "name"
    values = ["ubuntu/images-testing/*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_vpc" "open_web_ui" {
  cidr_block           = "10.1.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
}

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.open_web_ui.id
  cidr_block              = cidrsubnet(aws_vpc.open_web_ui.cidr_block, 8, 0)
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "open_web_ui_gw" {
  vpc_id = aws_vpc.open_web_ui.id
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.open_web_ui.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.open_web_ui_gw.id
  }
}

resource "aws_route_table_association" "public_rt_assoc" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_security_group" "allow_ssh_http" {
  name        = "allow_ssh_http"
  description = "Allow SSH and HTTP inbound traffic"
  vpc_id      = aws_vpc.open_web_ui.id

  # Allow SSH traffic
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  # Allow HTTP traffic
  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_key_pair" "my_public_ssh_key" {
  key_name   = "demo_key_pair"
  public_key = file("~/.ssh/id_ed25519.pub")
}

resource "aws_instance" "demo_ubuntu" {
  ami           = data.aws_ami.latest_ubuntu.id
  instance_type = var.aws_instance_type

  associate_public_ip_address = true
  key_name                    = aws_key_pair.my_public_ssh_key.key_name
  subnet_id                   = aws_subnet.public_subnet.id
  vpc_security_group_ids      = [aws_security_group.allow_ssh_http.id]

  user_data = file("${path.module}/scripts/setup_caddy.sh")

  tags = {
    Name        = "DemoInstance"
    Creator     = "Terraform"
    Environment = var.environment
  }
}
