variable "environment" {
  description = "The deployment environment name"
  type        = string
}

variable "docker_image" {
  description = "Docker image configuration"

  type = object({
    repository_name = string
    tag             = string
  })
}

variable "iam" {
  description = "IAM configuration values"

  type = object({
    policy = object({
      version = string
      effect  = string
    })

    actions = object({
      assume_role   = string
      s3_read       = list(string)
      s3_write      = list(string)
      s3_read_write = list(string)
      s3_list       = list(string)
    })
  })
}

variable "aws" {
  description = "AWS account and region configuration"

  type = object({
    account_id = string
    region     = string
    domain     = string
  })
}

variable "ecr_repository" {
  description = "All the key attributes of the ECR repo."

  type = object({
    url             = string
    arn             = string
    registry_id     = string
    repository_name = string
  })
}

variable "ecs" {
  description = "Amazon ECS cluster information."

  type = object({
    arn  = string
    name = string
  })
}

variable "codebuild" {
  type = object({
    id   = string
    arn  = string
    name = string
  })
}

variable "ecs_service_name" {
  description = "Name of the Amazon ECS service that runs your containerized application."
  type        = string
}

variable "image_definitions_file" {
  description = "The relative path to the JSON file that defines the Docker image(s) for the ECS task definition."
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

variable "codestar_connection" {
  description = "GitHub CodeStarConnections connection"

  type = object({
    id                = string
    arn               = string
    connection_status = string
  })
}

variable "ecs_task_role_arn" {
  description = "ARN of the IAM role that your ECS tasks will assume at runtime."
  type        = string
}

variable "ecs_log_group" {
  description = "Name of the CloudWatch Logs log group for ECS"
  type        = string
}

variable "iam_action_groups" {
  description = "Grouped IAM actions for services like logs, ecs, and ecr"

  type = map(object({
    create   = optional(list(string))
    write    = optional(list(string))
    read     = optional(list(string))
    describe = optional(list(string))
    pull     = optional(list(string))
    push     = optional(list(string))
  }))
}

variable "ecs_task_execution_role" {
  description = "ECS task execution IAM role (arn + name)"

  type = object({
    arn  = string
    name = string
  })
}

variable "get_secretsmanager_value" {
  description = "The JSON string or secret value retrieved from AWS Secrets Manager."
  type        = string
}

variable "codepipeline_artifacts" {
  description = "S3 bucket info for CodePipeline artifacts."

  type = object({
    arn    = string
    bucket = string
  })
}

variable "codebuild_role" {
  description = "Configuration for the CodeBuild IAM role"

  type = object({
    name = string
    arn  = string
    id   = string
  })
}
