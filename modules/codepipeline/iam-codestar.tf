resource "aws_iam_role_policy" "cp_codestar_connections_policy" {
  name = "CPCodeStarConnectionsPolicy"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "CodeStarAccessConnection"
        Effect = var.iam.policy.effect
        Action = [
          "codestar-connections:UseConnection",
          "codestar-connections:GetConnection",
          "codestar-connections:ListConnections"
        ]
        Resource = "*"
      }
    ]
  })
}
