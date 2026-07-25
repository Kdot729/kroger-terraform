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

variable "aws" {
  description = "AWS account and region configuration"

  type = object({
    account_id = string
    region     = string
    domain     = string
  })
}
