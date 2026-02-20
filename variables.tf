variable "aws_region" {
  description = "AWS 리전"
  type        = string
}

variable "environment" {
  description = "배포 환경 (예: dev, stage, prod). 리소스 이름·태그에 사용"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR 대역"
  type        = string
}

variable "service_name" {
  description = "서비스 식별 이름. 리소스 이름·태그에 사용"
  type        = string
}

variable "db_user" {
  description = "RDS 마스터 사용자명"
  type        = string
}

variable "db_password" {
  description = "RDS 마스터 비밀번호"
  type        = string
  sensitive   = true
}

# --- EC2 스펙 (서비스별 조정 가능) ---
variable "ec2_instance_type" {
  description = "EC2 인스턴스 타입"
  type        = string
  default     = "t3.medium"
}

variable "ec2_ami_id" {
  description = "EC2 AMI ID (비우면 기본 Amazon Linux 사용)"
  type        = string
  default     = ""
}

variable "asg_min_size" {
  description = "ASG 최소 인스턴스 수"
  type        = number
  default     = 1
}

variable "asg_max_size" {
  description = "ASG 최대 인스턴스 수"
  type        = number
  default     = 4
}

variable "asg_desired_capacity" {
  description = "ASG 희망 인스턴스 수"
  type        = number
  default     = 2
}

# --- RDS 스펙 (서비스별 조정 가능) ---
variable "rds_instance_class" {
  description = "RDS 인스턴스 클래스"
  type        = string
  default     = "db.t3.micro"
}

variable "rds_allocated_storage" {
  description = "RDS 할당 스토리지(GB)"
  type        = number
  default     = 20
}

variable "rds_db_name" {
  description = "RDS 생성 DB 이름"
  type        = string
  default     = "app_db"
}
