# Recherche dynamique de la dernière AMI Amazon Linux 2023 dans la région courante
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Security Group : uniquement HTTP (80) en entrant, aucun accès SSH
resource "aws_security_group" "web" {
  name        = "${var.project}-${var.env}-web-sg"
  description = "Allow HTTP inbound traffic to the Nginx instance only"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP depuis Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Tout le trafic sortant autorise"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project}-${var.env}-web-sg"
    Project     = var.project
    Environment = var.env
    ManagedBy   = "Terraform"
  }
}

# Instance EC2 Nginx dans le premier sous-réseau public
resource "aws_instance" "web" {
  ami                         = data.aws_ami.amazon_linux_2023.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true

  user_data = templatefile("${path.module}/templates/user_data.sh.tpl", {
    project = var.project
    env     = var.env
  })
  user_data_replace_on_change = true

  tags = {
    Name        = "${var.project}-${var.env}-web"
    Project     = var.project
    Environment = var.env
    ManagedBy   = "Terraform"
  }
}