output "secretsmanager_secret" {
  description = "Secrets Manager secret information"

  value = {
    arn  = aws_secretsmanager_secret.secrets.arn
    id   = aws_secretsmanager_secret.secrets.id
    name = aws_secretsmanager_secret.secrets.name
  }
}
