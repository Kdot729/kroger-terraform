output "ecs_service_name" {
  description = "Name of the Amazon ECS service that runs your containerized application."
  value       = local.ecs_service_name
}

output "ecs" {
  description = "Amazon ECS cluster information."

  value = {
    arn  = local.ecs_cluster.arn
    name = local.ecs_cluster_name
  }
}

