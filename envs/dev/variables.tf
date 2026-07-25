variable "aws_region" {
  description = "AWS region for ECR and CodeBuild"
  type        = string
}

variable "etl_github" {
  description = "Configuration for accessing the ETL GitHub repository"

  type = object({
    owner   = string
    repo    = string
    branch  = string
    ssh_key = string
  })

  sensitive = true
}

variable "atlas_github" {
  description = "Configuration for accessing the Atlas GitHub repository"

  type = object({
    owner   = string
    repo    = string
    branch  = string
    ssh_key = string
  })

  sensitive = true
}

variable "environment" {
  description = "The deployment environment name"
  type        = string
}

variable "codestar_connection_arn" {
  type        = string
  description = "The ARN of the AWS CodeStar Connections resource used to connect to GitHub."
}

variable "image_definitions_file" {
  type        = string
  description = "The relative path to the JSON file that defines the Docker image(s) for the ECS task definition."
}

variable "database" {
  description = "PostgreSQL database configuration"

  type = object({
    username = string
    password = string
    name     = string
    port     = number
  })

  sensitive = true
}

variable "deployment_configuration" {
  description = "Deployment configuration for the ECS service."

  type = object({
    max_deploy_percent = number
    min_deploy_percent = number
  })
}

variable "docker_image" {
  description = "Docker image configuration"

  type = object({
    repository_name = string
    tag             = string
  })
}
