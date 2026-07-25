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

variable "docker_image" {
  description = "Docker image configuration"

  type = object({
    repository_name = string
    tag             = string
  })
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
