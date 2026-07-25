resource "aws_iam_role_policy" "ecs_task_secrets_policy" {
  name = "ECSTaskSecretsPolicy"
  role = aws_iam_role.ecs_task_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid      = "ECSTaskSecretsGetSecretValue"
        Effect   = var.iam.policy.effect
        Action   = var.get_secretsmanager_value
        Resource = var.secretsmanager_secrets_arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "ecs_execution_secrets_policy" {
  name = "ECSExecutionSecretsPolicy"
  role = local.ecs_task_execution_role_id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid      = "ECSExecutionSecretsGetSecretValue"
        Effect   = var.iam.policy.effect
        Action   = var.get_secretsmanager_value
        Resource = var.secretsmanager_secrets_arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "ecs_execution_logging_policy" {
  name = "ECSExecutionLoggingPolicy"
  role = local.ecs_task_execution_role_id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "ECSCloudWatchLogs"
        Effect = var.iam.policy.effect
        Action = concat(
          local.iam_action_groups.logs.describe,
          local.iam_action_groups.logs.create,
          local.iam_action_groups.logs.write

        )
        Resource = [
          for suffix in ["", ":*"] :
          "arn:aws:logs:${var.aws.region}:${var.aws.account_id}:log-group:/aws/${var.ecs_log_group}/${var.docker_image.repository_name}${suffix}"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy" "ecs_task_execution_policy" {
  name = "ECSTaskExecutionPolicy"
  role = local.ecs_task_execution_role_id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid      = "ECRAuth"
        Effect   = var.iam.policy.effect
        Action   = ["ecr:GetAuthorizationToken"]
        Resource = "*"
      },
      {
        Sid      = "ECRPull"
        Effect   = var.iam.policy.effect
        Action   = local.iam_action_groups.ecr.pull
        Resource = var.ecr_repository_arn
      },
      {
        Sid    = "CloudWatchLogs"
        Effect = var.iam.policy.effect
        Action = concat(
          local.iam_action_groups.logs.describe,
          local.iam_action_groups.logs.create,
          local.iam_action_groups.logs.write,
        )
        Resource = local.ecs_logs
      }
    ]
  })
}
