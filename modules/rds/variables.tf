variable "vpc_id" {
  description = "RDS 보안 그룹을 둘 VPC ID"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR (RDS SG 인바운드용)"
  type        = string
}

variable "private_subnet_ids" {
  description = "RDS 서브넷 그룹에 사용할 프라이빗 서브넷 ID 목록"
  type        = list(string)
}

variable "service_name" {
  description = "서비스 이름"
  type        = string
}

variable "environment" {
  description = "배포 환경"
  type        = string
  default     = "dev"
}

variable "db_password" {
  description = "RDS 마스터 비밀번호"
  type        = string
  sensitive   = true
}

variable "db_username" {
  description = "RDS 마스터 사용자명"
  type        = string
}

variable "db_name" {
  description = "생성할 DB 이름"
  type        = string
}

variable "instance_class" {
  description = "RDS 인스턴스 클래스"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "할당 스토리지(GB)"
  type        = number
  default     = 20
}
