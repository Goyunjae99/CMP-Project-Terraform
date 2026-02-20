output "db_endpoint" {
  description = "RDS 엔드포인트 (호스트:포트)"
  value       = aws_db_instance.postgres.endpoint
}

output "db_name" {
  description = "RDS DB 이름"
  value       = aws_db_instance.postgres.db_name
}
