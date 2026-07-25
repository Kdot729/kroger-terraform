output "database_host" {
  description = "RDS endpoint address"
  value       = aws_db_instance.postgres.address
}
