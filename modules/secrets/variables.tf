variable "image_definitions_file" {
  type        = string
  description = "The relative path to the JSON file that defines the Docker image(s) for the ECS task definition."
}

variable "aws" {
  description = "AWS account and region configuration"

  type = object({
    account_id = string
    region     = string
    domain     = string
  })
}

variable "environment" {
  description = "The deployment environment name"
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

variable "docker_image" {
  description = "Docker image configuration"

  type = object({
    repository_name = string
    tag             = string
  })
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

variable "database_host" {
  description = "RDS endpoint address"
  type        = string
}
