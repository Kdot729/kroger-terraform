locals {
  ecs_task_execution_role = aws_iam_role.ecs_task_execution_role
  ecs_task_role_arn       = aws_iam_role.ecs_task_role.arn

  ecs_task_execution_role_id = local.ecs_task_execution_role.id

  create_log_actions = local.iam_action_groups.logs.create
  create_and_put_log_actions = concat(
    local.iam_action_groups.logs.create,
    local.iam_action_groups.logs.write
  )

  describe_log_actions = local.iam_action_groups.logs.describe

  ecs_read_actions = local.iam_action_groups.ecs.read

  ecr_image_fetch_actions = local.iam_action_groups.ecr.pull

  ecr_image_list_actions = concat(
    local.iam_action_groups.ecr.pull,
    [
      "ecr:ListImages",
    ]
  )

  ecr_describe_repo_and_image_actions = concat(
    local.iam_action_groups.ecr.pull,
    local.iam_action_groups.ecr.describe
  )

  ecs_logs = [
    for suffix in ["", ":*"] :
    "arn:aws:logs:${var.aws.region}:${var.aws.account_id}:log-group:/${var.ecs_log_group}/${var.docker_image.repository_name}${suffix}"
  ]
}
