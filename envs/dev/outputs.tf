output "codestar_connection" {
  description = "GitHub CodeStarConnections connection as a typed object"
  value = {
    owner             = data.aws_codestarconnections_connection.etl_github.id
    id                = data.aws_codestarconnections_connection.etl_github.id
    arn               = data.aws_codestarconnections_connection.etl_github.arn
    connection_status = data.aws_codestarconnections_connection.etl_github.connection_status
  }
}

output "aws" {
  description = "AWS account and region configuration"
  value = {
    account_id = data.aws_caller_identity.current.account_id
    region     = data.aws_region.current.name
    domain     = "amazonaws.com"
  }
}

output "docker_endpoint" {
  value = data.aws_ecr_authorization_token.token.proxy_endpoint
}


output "docker_user_name" {
  value = data.aws_ecr_authorization_token.token.user_name
}

output "docker_password" {
  value     = data.aws_ecr_authorization_token.token.password
  sensitive = true
}
