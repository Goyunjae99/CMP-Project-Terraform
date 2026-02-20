variable "vpc_id" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_id" {
  description = "EICE 등에 사용할 퍼블릭 서브넷 ID (미사용 시 비워둬도 됨)"
  type        = string
  default     = ""
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "service_name" {
  type = string
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "db_endpoint" {
  type = string
}

variable "db_name" {
  description = "RDS DB 이름 (연결 문자열용)"
  type        = string
}

variable "db_user" {
  type = string
}

variable "db_pass" {
  type      = string
  sensitive = true
}

variable "target_group_arn" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "ami_id" {
  description = "AMI ID. 비우면 Amazon Linux 2023 최신 사용"
  type        = string
  default     = ""
}

variable "asg_min_size" {
  type    = number
  default = 1
}

variable "asg_max_size" {
  type    = number
  default = 4
}

variable "asg_desired_capacity" {
  type    = number
  default = 2
}
