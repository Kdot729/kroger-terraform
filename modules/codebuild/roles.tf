resource "aws_iam_role" "codebuild_role" {
  name = "CodebuildRole"

  assume_role_policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid       = "AllowCodeBuildAssumeRole"
        Effect    = var.iam.policy.effect
        Action    = var.iam.actions.assume_role
        Principal = { Service = "codebuild.${var.aws.domain}" }
      }
    ]
  })
}
