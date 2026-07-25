locals {
  ecs_task_name       = "${var.docker_image.repository_name}-task"
  fargate_launch_type = "FARGATE"
  ecs_cluster_name    = "${var.docker_image.repository_name}-cluster"
  ecs_service_name    = "${var.docker_image.repository_name}-service"
  ecs_cluster         = aws_ecs_cluster.ecs_cluster
}
