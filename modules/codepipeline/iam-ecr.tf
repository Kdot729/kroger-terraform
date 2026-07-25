resource "aws_iam_role_policy" "codepipeline_ecr_read_policy" {
  name = "CodePipelineECRReadPolicy"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid      = "ECRGetAuth"
        Effect   = var.iam.policy.effect
        Action   = ["ecr:GetAuthorizationToken"]
        Resource = "*"
      },
      {
        Sid    = "ECRRepoRead"
        Effect = var.iam.policy.effect
        Action = concat(
          var.iam_action_groups.ecr.pull,
          var.iam_action_groups.ecr.describe
        )
        Resource = var.ecr_repository.arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "codepipeline_ecr_policy" {
  name = "CodePipelineECRPolicy"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "ECRAuth"
        Effect = var.iam.policy.effect
        Action = [
          "ecr:GetAuthorizationToken"
        ]
        Resource = "*"
      },
      {
        Sid    = "ECRRepoAccess"
        Effect = var.iam.policy.effect
        Action = concat(
          var.iam_action_groups.ecr.pull,
          var.iam_action_groups.ecr.describe,

          [
            "ecr:DescribeImageScanFindings"
          ]
        )
        Resource = var.ecr_repository.arn
      }
    ]
  })
}
