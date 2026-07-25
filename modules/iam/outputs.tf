output "ecs_task_role_arn" {
  description = "ARN of the IAM role that your ECS tasks will assume at runtime."
  value       = local.ecs_task_role_arn
}
output "ecs_task_execution_role" {
  description = "Attributes of the ECS task execution IAM role"
  value = {
    arn  = aws_iam_role.ecs_task_execution_role.arn
    name = aws_iam_role.ecs_task_execution_role.name
  }
}

output "iam_action_groups" {
  description = "Grouped IAM actions for services like logs, ecs, and ecr"
  value       = local.iam_action_groups
}
