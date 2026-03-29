terraform {
  required_version = ">= 1.4"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# ─── Provider ────────────────────────────────────────────────────────────────

provider "aws" {
  region = var.aws_region
}

# ─── AMI Ubuntu 24.04 ───────────────────────────────────────────────────────

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ─── Key Pair SSH ────────────────────────────────────────────────────────────

resource "aws_key_pair" "deployer" {
  key_name   = "${var.project_name}-key"
  public_key = var.ssh_public_key
}

# ─── Security Group ──────────────────────────────────────────────────────────

resource "aws_security_group" "web" {
  name        = "${var.project_name}-sg"
  description = "SSH + HTTP + HTTPS"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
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
    Name       = "${var.project_name}-sg"
    managed_by = "terraform"
  }
}

# ─── Instance EC2 (Free Tier: t2.micro) ─────────────────────────────────────

resource "aws_instance" "app" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = aws_key_pair.deployer.key_name

  vpc_security_group_ids = [aws_security_group.web.id]

  root_block_device {
    volume_size = 30    # Max gratuit sur free tier
    volume_type = "gp3"
  }

  user_data = templatefile("${path.module}/scripts/init.sh", {
    github_repo_url = var.github_repo_url
    app_port        = var.app_port
    domain_name     = var.domain_name
  })

  tags = {
    Name        = var.project_name
    Environment = var.environment
    managed_by  = "terraform"
  }
}

# ─── Elastic IP (gratuite tant qu'attachée) ──────────────────────────────────

resource "aws_eip" "app" {
  instance = aws_instance.app.id

  tags = {
    Name       = "${var.project_name}-eip"
    managed_by = "terraform"
  }
}