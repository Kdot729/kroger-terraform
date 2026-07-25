resource "aws_codebuild_project" "codebuild" {
  name         = local.codebuild_name
  description  = "CodeBuild project for ${var.docker_image.repository_name} in ${var.environment} environment"
  service_role = local.codebuild_role.arn

  artifacts { type = "CODEPIPELINE" }
  cache {
    type  = "LOCAL"
    modes = ["LOCAL_SOURCE_CACHE"]
  }

  vpc_config {
    vpc_id             = var.vpc.id
    subnets            = var.private_subnet_ids
    security_group_ids = [var.codebuild_security_group.id]
  }

  environment {
    compute_type                = "BUILD_GENERAL1_SMALL"
    image                       = "aws/codebuild/standard:7.0"
    type                        = "LINUX_CONTAINER"
    image_pull_credentials_type = "CODEBUILD"
    privileged_mode             = true

    environment_variable {
      name  = "AWS_DEFAULT_REGION"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:aws_default_region"
    }

    environment_variable {
      name  = "AWS_ACCOUNT_ID"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:aws_account_id"
    }

    environment_variable {
      name  = "IMAGE_REPO_NAME"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:image_repo_name"
    }

    environment_variable {
      name  = "IMAGE_TAG"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:image_tag"
    }

    environment_variable {
      name  = "IMAGE_DEFINITIONS_FILE"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:image_definitions_file"
    }

    environment_variable {
      name  = "ETL_GITHUB_OWNER"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:etl_github_owner"
    }

    environment_variable {
      name  = "ETL_GITHUB_REPO"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:etl_github_repo"
    }

    environment_variable {
      name  = "ETL_GITHUB_BRANCH"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:etl_github_branch"
    }

    environment_variable {
      name  = "ETL_GITHUB_SSH_KEY"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:etl_github_ssh_key"
    }

    environment_variable {
      name  = "ATLAS_GITHUB_OWNER"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:atlas_github_owner"
    }

    environment_variable {
      name  = "ATLAS_GITHUB_REPO"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:atlas_github_repo"
    }

    environment_variable {
      name  = "ATLAS_GITHUB_BRANCH"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:atlas_github_branch"
    }

    environment_variable {
      name  = "ATLAS_GITHUB_SSH_KEY"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:atlas_github_ssh_key"
    }

    environment_variable {
      name  = "DB_HOST"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:db_host"
    }

    environment_variable {
      name  = "DB_PORT"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:db_port"
    }

    environment_variable {
      name  = "DB_NAME"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:db_name"
    }

    environment_variable {
      name  = "DB_USERNAME"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:db_username"
    }

    environment_variable {
      name  = "DB_PASSWORD"
      type  = local.secretsmanager_type
      value = "${var.secretsmanager_secret_arn}:db_password"
    }
  }

  source {
    type      = "CODEPIPELINE"
    buildspec = "buildspec.yml"
  }

  tags = {
    Name        = local.codebuild_name
    Environment = var.environment
  }
}
