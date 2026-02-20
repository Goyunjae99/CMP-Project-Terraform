variable "vpc_cidr" {
  description = "VPC에 할당할 CIDR 대역"
  type        = string
}

variable "service_name" {
  description = "서비스 이름"
  type        = string
}

variable "environment" {
  description = "배포 환경 (dev, stage, prod)"
  type        = string
  default     = "dev"
}
