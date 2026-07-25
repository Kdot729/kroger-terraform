resource "aws_iam_role" "ecs_task_role" {
  name = "ECSTaskRole"

  assume_role_policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Effect    = var.iam.policy.effect
        Principal = { Service = "ecs-tasks.${var.aws.domain}" }
        Action    = var.iam.actions.assume_role
      }
    ]
  })
}

resource "aws_iam_role" "ecs_task_execution_role" {
  name = "ECSTaskExecutionRole"

  assume_role_policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid       = "AllowECSTasksAssumeRole"
        Effect    = var.iam.policy.effect
        Action    = var.iam.actions.assume_role
        Principal = { Service = "ecs-tasks.${var.aws.domain}" }
      }
    ]
  })
}

