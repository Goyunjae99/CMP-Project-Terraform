variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "service_name" {
  type = string
}

variable "environment" {
  type    = string
  default = "dev"
}
