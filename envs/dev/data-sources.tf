data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_ecr_authorization_token" "token" {
  registry_id = local.aws.account_id
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_codestarconnections_connection" "etl_github" {
  arn = var.codestar_connection_arn
}
