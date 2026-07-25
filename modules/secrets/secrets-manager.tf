locals {
  secretsmanager_name = "${var.docker_image.repository_name}-secrets"
}

resource "aws_secretsmanager_secret" "secrets" {
  name                    = local.secretsmanager_name
  recovery_window_in_days = 0
  description             = "Secrets for ${var.docker_image.repository_name} in ${var.environment} environment"

  tags = {
    Name        = local.secretsmanager_name
    Environment = var.environment
  }
}

resource "aws_secretsmanager_secret_version" "secret_values" {
  secret_id = aws_secretsmanager_secret.secrets.id
  secret_string = jsonencode(
    {
      etl_github_ssh_key = var.etl_github.ssh_key
      etl_github_owner   = var.etl_github.owner
      etl_github_repo    = var.etl_github.repo
      etl_github_branch  = var.etl_github.branch

      atlas_github_ssh_key = var.atlas_github.ssh_key
      atlas_github_owner   = var.atlas_github.owner
      atlas_github_repo    = var.atlas_github.repo
      atlas_github_branch  = var.atlas_github.branch

      aws_default_region     = var.aws.region
      aws_account_id         = var.aws.account_id
      image_repo_name        = var.docker_image.repository_name
      image_tag              = var.docker_image.tag
      image_definitions_file = var.image_definitions_file

      db_host     = var.database_host
      db_port     = var.database.port
      db_name     = var.database.name
      db_username = var.database.username
      db_password = var.database.password
    }
  )
}
