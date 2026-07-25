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

variable "private_subnet_ids" {
  description = "List of private subnet IDs where the resource will be deployed."
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID to associate with the resource."
  type        = string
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

variable "database_config" {
  description = "Database instance configuration"

  type = object({
    engine_version    = string
    instance_class    = string
    allocated_storage = number
  })

  default = {
    engine_version    = "16.14"
    instance_class    = "db.t3.micro"
    allocated_storage = 20
  }
}

variable "backup_retention_period" {
  description = "The number of days to retain automated backups. Set to 0 to disable automated backups."
  type        = number
  default     = 0
}
