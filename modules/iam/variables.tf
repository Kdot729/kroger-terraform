variable "environment" {
  description = "The deployment environment name"
  type        = string
}


variable "aws" {
  description = "AWS account and region configuration"

  type = object({
    account_id = string
    region     = string
    domain     = string
  })
}


variable "ecr_repository_arn" {
  description = "ARN of the Amazon ECR repository where your Docker images are stored."
  type        = string
}

variable "ecs_log_group" {
  description = "Name of the CloudWatch Logs log group for ECS"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs where the resource will be deployed."
  type        = list(string)
}

variable "secretsmanager_secrets_arn" {
  description = "ARN of the AWS Secrets Manager secret containing sensitive data such as API tokens or credentials."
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

variable "get_secretsmanager_value" {
  description = "The JSON string or secret value retrieved from AWS Secrets Manager."
  type        = string
}
