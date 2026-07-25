resource "aws_security_group" "rds" {
  name        = "${var.docker_image.repository_name}-rds-sg"
  description = "Security group for the PostgreSQL RDS instance, allowing database access from ${var.docker_image.repository_name}"
  vpc_id      = local.vpc_id

  ingress {
    description = "Allow PostgreSQL access from the VPC"
    from_port   = var.database_port
    to_port     = var.database_port
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
