locals {
  secretsmanager_type = "SECRETS_MANAGER"
  codebuild_role      = aws_iam_role.codebuild_role
  codebuild_name      = "${var.docker_image.repository_name}-codebuild"
}
