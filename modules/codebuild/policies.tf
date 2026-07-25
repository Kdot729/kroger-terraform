resource "aws_iam_role_policy" "codebuild_secrets" {
  name = "CodeBuildSecrets"
  role = local.codebuild_role.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "CodeBuildGetSecretValue"
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue"
        ]

        Resource = var.secretsmanager_secret_arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "codebuild_vpc" {
  name = "CodeBuildVpcAccess"
  role = local.codebuild_role.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "CodeBuildVpcAccess"
        Effect = "Allow"

        Action = [
          "ec2:CreateNetworkInterface",
          "ec2:CreateNetworkInterfacePermission",
          "ec2:DeleteNetworkInterface",
          "ec2:DescribeDhcpOptions",
          "ec2:DescribeNetworkInterfaces",
          "ec2:DescribeRouteTables",
          "ec2:DescribeSecurityGroups",
          "ec2:DescribeSubnets",
          "ec2:DescribeVpcs"
        ]

        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "codebuild_access" {
  role       = local.codebuild_role.name
  policy_arn = "arn:aws:iam::aws:policy/AWSCodeBuildDeveloperAccess"
}

resource "aws_iam_role_policy" "codebuild_logs_policy" {
  name = "CodeBuildLogsPolicy"
  role = local.codebuild_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "CodeBuildCloudWatchLogs"
        Effect = var.iam.policy.effect
        Action = concat(
          var.iam_action_groups.logs.create,
          var.iam_action_groups.logs.write
        )
        Resource = [
          for suffix in ["", ":*"] :
          "arn:aws:logs:${var.aws.region}:${var.aws.account_id}:log-group:/aws/codebuild/${var.docker_image.repository_name}*${suffix}"
        ]
      }
    ]
  })
}
