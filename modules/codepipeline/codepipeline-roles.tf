resource "aws_iam_role" "codepipeline_role" {
  name = "CodePipelineRole"
  assume_role_policy = jsonencode({
    Version = var.iam.policy.version,
    Statement = [
      {
        Sid       = "AllowCodePipelineAssumeRole"
        Effect    = var.iam.policy.effect,
        Principal = { Service = "codepipeline.${var.aws.domain}" },
        Action    = var.iam.actions.assume_role
      }
    ]
  })
}
