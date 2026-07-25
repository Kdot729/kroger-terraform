variable "docker_image" {
  description = "Docker image configuration"

  type = object({
    repository_name = string
    tag             = string
  })
}

variable "environment" {
  description = "The deployment environment name"
  type        = string
}

variable "deployment_configuration" {
  description = "Deployment configuration for the ECS service."

  type = object({
    max_deploy_percent = number
    min_deploy_percent = number
  })
}

variable "public_subnets" {
  description = "List of public subnet IDs where resources requiring public network access will be deployed."
  type        = list(string)
}

variable "security_group_id" {
  description = "ID of the security group to associate with your ECS tasks or other resources."
  type        = string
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

variable "ecs_task_role_arn" {
  description = "ARN of the IAM role that your ECS tasks will assume at runtime."
  type        = string
}

variable "ecs_task_execution_role" {
  description = "ECS task execution IAM role (arn + name)"
  type = object({
    arn  = string
    name = string
  })
}

variable "ecs_log_group" {
  description = "Name of the CloudWatch Logs log group for ECS"
  type        = string
}

variable "ecr_image_uri" {
  description = "Full URI of the Docker image in ECR, including the registry, repository name, and tag."
  type        = string
}
