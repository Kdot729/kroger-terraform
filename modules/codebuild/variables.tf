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

variable "secretsmanager_secret_arn" {
  description = "AWS Secrets Manager ARN"

  type = string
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

variable "vpc" {
  description = "Existing VPC"

  type = object({
    id   = string
    arn  = string
    cidr = string
  })
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs where the resource will be deployed."
  type        = list(string)
}

variable "codebuild_security_group" {
  description = "CodeBuild security group"

  type = object({
    id   = string
    arn  = string
    name = string
  })
}
