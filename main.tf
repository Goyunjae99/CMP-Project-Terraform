terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# AWS 인증: 아래 중 하나만 설정하면 됨
# - 환경 변수: AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY [, AWS_SESSION_TOKEN ]
# - AWS CLI 설정: aws configure (자격증명은 ~/.aws/credentials 에 저장)
# - IAM 역할: EC2/ECS 등에서 실행 시 자동 사용
provider "aws" {
  region = var.aws_region
  # access_key, secret_key 는 코드에 넣지 말고 환경 변수 또는 shared credentials 사용
}

# 1. VPC
module "vpc" {
  source       = "./modules/vpc"
  vpc_cidr     = var.vpc_cidr
  service_name = var.service_name
  environment  = var.environment
}

# 2. ALB (EC2 타겟용)
module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  service_name      = var.service_name
  environment       = var.environment
}

# 3. RDS
module "rds" {
  source                 = "./modules/rds"
  vpc_id                 = module.vpc.vpc_id
  vpc_cidr               = var.vpc_cidr
  private_subnet_ids     = module.vpc.private_subnet_ids
  service_name           = var.service_name
  environment            = var.environment
  db_password            = var.db_password
  db_username            = var.db_user
  db_name                = var.rds_db_name
  instance_class         = var.rds_instance_class
  allocated_storage      = var.rds_allocated_storage
}

# 4. EC2 (앱 서버)
module "ec2" {
  source                  = "./modules/ec2"
  vpc_id                  = module.vpc.vpc_id
  vpc_cidr                = var.vpc_cidr
  private_subnet_ids      = module.vpc.private_subnet_ids
  db_endpoint             = module.rds.db_endpoint
  db_name                 = module.rds.db_name
  db_user                 = var.db_user
  db_pass                 = var.db_password
  target_group_arn        = module.alb.target_group_arn
  service_name            = var.service_name
  environment             = var.environment
  instance_type           = var.ec2_instance_type
  ami_id                  = var.ec2_ami_id
  asg_min_size            = var.asg_min_size
  asg_max_size            = var.asg_max_size
  asg_desired_capacity    = var.asg_desired_capacity
}
