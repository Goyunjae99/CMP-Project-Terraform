# AMI: 지정이 없으면 Amazon Linux 2023 최신
data "aws_ami" "amazon_linux" {
  count       = var.ami_id == "" ? 1 : 0
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-kernel-*-x86_64"]
  }
}

locals {
  name_prefix = "${var.service_name}-${var.environment}"
  ami_id      = var.ami_id != "" ? var.ami_id : data.aws_ami.amazon_linux[0].id
}

# EICE용 SG (SSH는 VPC 내부에서만)
resource "aws_security_group" "eice_sg" {
  name        = "${local.name_prefix}-eice-sg"
  vpc_id      = var.vpc_id
  description = "EC2 Instance Connect Endpoint"

  egress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }
}

# EC2 앱 서버 SG
resource "aws_security_group" "ec2_sg" {
  name        = "${local.name_prefix}-ec2-sg"
  description = "EC2 app servers (HTTP from VPC, SSH via EICE)"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.eice_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_launch_template" "app_lt" {
  name_prefix   = "${local.name_prefix}-lt-"
  image_id      = local.ami_id
  instance_type = var.instance_type

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.ec2_sg.id]
  }

  user_data = base64encode(<<-EOF
    #!/bin/bash
    echo "DATABASE_URL=postgresql://${var.db_user}:${var.db_pass}@${var.db_endpoint}/${var.db_name}" >> /etc/environment
    EOF
  )
}

resource "aws_autoscaling_group" "app_asg" {
  name                = "${local.name_prefix}-asg"
  min_size            = var.asg_min_size
  max_size            = var.asg_max_size
  desired_capacity    = var.asg_desired_capacity
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.target_group_arn]

  launch_template {
    id      = aws_launch_template.app_lt.id
    version = "$Latest"
  }
}

resource "aws_ec2_instance_connect_endpoint" "main" {
  subnet_id          = var.private_subnet_ids[0]
  security_group_ids = [aws_security_group.eice_sg.id]
  tags               = { Name = "${local.name_prefix}-eice" }
}
