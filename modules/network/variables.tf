variable "docker_image" {
  description = "Docker image configuration"

  type = object({
    repository_name = string
    tag             = string
  })
}

variable "available_availability_zones_names" {
  description = "A list of available Availability Zone names to use when deploying resources."
  type        = list(string)
}

variable "database_port" {
  description = "The port number used by the PostgreSQL database."
  type        = number
}
