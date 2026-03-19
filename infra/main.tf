terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "app_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "logan-jr-devops-bucket"
    Environment = var.environment
    Project     = "jr-devops-challenge"
  }
}

resource "aws_security_group" "app_sg" {
  name        = "logan-jr-devops-sg"
  description = "Security group for EC2 and RDS access"

  ingress {
    from_port   = 22
    to_port     = 22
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

  tags = {
    Name        = "logan-jr-devops-sg"
    Environment = var.environment
    Project     = "jr-devops-challenge"
  }
}

resource "aws_instance" "app_server" {
  ami                    = var.ec2_ami
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name        = "logan-jr-devops-ec2"
    Environment = var.environment
    Project     = "jr-devops-challenge"
  }
}

resource "aws_db_instance" "app_db" {
  identifier             = "logan-jr-devops-db"
  allocated_storage      = 20
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = var.db_instance_class
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  skip_final_snapshot    = true
  publicly_accessible    = false
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name        = "logan-jr-devops-rds"
    Environment = var.environment
    Project     = "jr-devops-challenge"
  }
}

output "ec2_public_ip" {
  value = aws_instance.app_server.public_ip
}

output "s3_bucket_name" {
  value = aws_s3_bucket.app_bucket.bucket
}

output "rds_endpoint" {
  value = aws_db_instance.app_db.endpoint
}
