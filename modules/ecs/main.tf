resource "aws_ecs_cluster" "ecs_cluster" {
  name = local.ecs_cluster_name

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = {
    Name        = local.ecs_cluster_name
    Description = "ECS cluster ${local.ecs_cluster_name} for ${var.environment} environment"
  }
}

resource "aws_cloudwatch_log_group" "cloudwatch_logs" {
  name              = "/${var.ecs_log_group}/${var.docker_image.repository_name}"
  retention_in_days = 1

  tags = {
    Name        = "${var.docker_image.repository_name}-logs"
    Description = "CloudWatch log group for ${var.docker_image.repository_name} in ${var.environment} environment"
  }
}

resource "aws_ecs_task_definition" "esc_task" {
  family                   = local.ecs_task_name
  network_mode             = "awsvpc"
  requires_compatibilities = [local.fargate_launch_type]
  cpu                      = "1024"
  memory                   = "2048"
  execution_role_arn       = var.ecs_task_execution_role.arn
  task_role_arn            = var.ecs_task_role_arn

  container_definitions = jsonencode([
    {
      name      = var.docker_image.repository_name
      image     = var.ecr_image_uri
      essential = true
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.cloudwatch_logs.name
          "awslogs-region"        = var.aws.region
          "awslogs-stream-prefix" = var.ecs_log_group
        }
      }
    }
  ])

  tags = {
    Name        = local.ecs_task_name
    Description = "ECS task definition for ${var.docker_image.repository_name} in ${var.environment} environment"
  }
}

resource "aws_ecs_service" "ecs_service" {
  name            = local.ecs_service_name
  cluster         = local.ecs_cluster.id
  task_definition = aws_ecs_task_definition.esc_task.arn
  desired_count   = 1
  launch_type     = local.fargate_launch_type

  network_configuration {
    subnets          = var.public_subnets
    security_groups  = [var.security_group_id]
    assign_public_ip = true
  }

  deployment_maximum_percent         = var.deployment_configuration.max_deploy_percent
  deployment_minimum_healthy_percent = var.deployment_configuration.min_deploy_percent
  force_new_deployment               = true

  tags = {
    Name        = local.ecs_service_name
    Description = "ECS service for ${var.docker_image.repository_name} in ${var.environment} environment"
  }
}
