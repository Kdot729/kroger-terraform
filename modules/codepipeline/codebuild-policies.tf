resource "aws_iam_role_policy" "codebuild_ecr_auth_policy" {
  name = "CodeBuildECRAuthPolicy"
  role = var.codebuild_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "ECRGetAuthToken"
        Effect = var.iam.policy.effect
        Action = [
          "ecr:GetAuthorizationToken"
        ]
        Resource = "*"
      },
      {
        Effect = var.iam.policy.effect
        Action = concat(
          var.iam_action_groups.ecr.pull,
          [
            "ecr:InitiateLayerUpload",
            "ecr:UploadLayerPart",
            "ecr:CompleteLayerUpload",
            "ecr:PutImage"
          ]
        )
        Resource = var.ecr_repository.arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "codebuild_s3_write_policy" {
  name = "CodeBuildS3WritePolicy"
  role = var.codebuild_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid      = "S3PutObjects"
        Effect   = var.iam.policy.effect
        Action   = var.iam.actions.s3_write
        Resource = local.codepipeline_object_arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "codebuild_s3_read_policy" {
  name = "CodeBuildS3ReadPolicy"
  role = var.codebuild_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid      = "S3ListBucket"
        Effect   = var.iam.policy.effect
        Action   = var.iam.actions.s3_list
        Resource = local.codepipeline_bucket_arn
      },
      {
        Sid    = "S3ReadObjects"
        Effect = var.iam.policy.effect
        Action = concat(
          var.iam.actions.s3_read,
          ["s3:GetObjectVersion"]
        )
        Resource = local.codepipeline_object_arn
      }
    ]
  })
}

