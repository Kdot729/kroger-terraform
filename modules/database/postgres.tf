resource "aws_db_subnet_group" "postgres_sg" {
  name        = local.postgres_sg_name
  description = "Subnet group for PostgreSQL RDS instances used by ${var.docker_image.repository_name} in ${var.environment} environment"
  subnet_ids  = var.private_subnet_ids

  tags = {
    Name        = local.postgres_sg_name
    Environment = var.environment
  }
}

resource "aws_db_instance" "postgres" {
  identifier = var.docker_image.repository_name

  engine         = "postgres"
  engine_version = var.database_config.engine_version
  instance_class = var.database_config.instance_class

  allocated_storage = var.database_config.allocated_storage

  db_name  = var.database.name
  username = var.database.username
  password = var.database.password

  vpc_security_group_ids = [var.security_group_id]
  db_subnet_group_name   = aws_db_subnet_group.postgres_sg.name

  publicly_accessible = false
  skip_final_snapshot = true

  backup_retention_period = var.backup_retention_period

  tags = {
    Name        = var.docker_image.repository_name
    Environment = var.environment
    Description = "PostgreSQL RDS instance"
  }
}

