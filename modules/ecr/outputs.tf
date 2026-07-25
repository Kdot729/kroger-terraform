output "ecr_repository" {
  description = "All the key attributes of the ECR repo."
  value = {
    url             = aws_ecr_repository.ecr_repository.repository_url
    arn             = aws_ecr_repository.ecr_repository.arn
    registry_id     = aws_ecr_repository.ecr_repository.registry_id
    repository_name = aws_ecr_repository.ecr_repository.name
  }
}

output "ecr_image_uri" {
  description = "Full URI of the Docker image in ECR, including the registry, repository name, and tag."
  value       = local.ecr_image_uri
}
