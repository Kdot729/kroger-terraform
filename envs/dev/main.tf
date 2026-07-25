module "network" {
  source = "../../modules/network"

  docker_image                       = var.docker_image
  database_port                      = var.database.port
  available_availability_zones_names = data.aws_availability_zones.available.names
}

module "database" {
  source = "../../modules/database"

  docker_image = var.docker_image

  environment = var.environment

  private_subnet_ids = module.network.private_subnet_ids
  security_group_id  = module.network.rds_security_group_id

  database = var.database
}

module "storage" {
  source = "../../modules/storage"

  iam               = local.iam
  iam_action_groups = module.iam.iam_action_groups

  aws          = local.aws
  docker_image = var.docker_image
}

module "secrets" {
  source = "../../modules/secrets"

  aws = local.aws

  environment = var.environment

  etl_github   = var.etl_github
  atlas_github = var.atlas_github

  docker_image = var.docker_image

  image_definitions_file = var.image_definitions_file

  database      = var.database
  database_host = module.database.database_host
}

module "iam" {
  source = "../../modules/iam"

  aws = local.aws

  subnet_ids = module.network.public_subnets

  secretsmanager_secrets_arn = module.secrets.secretsmanager_secret.arn

  environment = var.environment
  iam         = local.iam

  get_secretsmanager_value = local.get_secretsmanager_value

  docker_image = var.docker_image

  ecs_log_group      = local.ecs_log_group
  ecr_repository_arn = module.ecr.ecr_repository.arn
}

module "ecr" {
  source = "../../modules/ecr"

  docker_image = var.docker_image
  environment  = var.environment
  aws          = local.aws
}

module "ecs" {
  source = "../../modules/ecs"

  environment = var.environment

  ecs_log_group            = local.ecs_log_group
  ecr_image_uri            = module.ecr.ecr_image_uri
  deployment_configuration = var.deployment_configuration

  public_subnets = module.network.public_subnets

  docker_image = var.docker_image

  security_group_id = module.network.security_group_id

  aws = local.aws

  iam = local.iam

  ecs_task_role_arn       = module.iam.ecs_task_role_arn
  ecs_task_execution_role = module.iam.ecs_task_execution_role
}

module "codebuild" {
  source = "../../modules/codebuild"

  secretsmanager_secret_arn = module.secrets.secretsmanager_secret.arn
  iam                       = local.iam
  iam_action_groups         = module.iam.iam_action_groups
  environment               = var.environment
  docker_image              = var.docker_image
  aws                       = local.aws
  private_subnet_ids        = module.network.private_subnet_ids
  vpc                       = module.network.vpc
  codebuild_security_group  = module.network.codebuild_security_group
}

module "codepipeline" {
  source = "../../modules/codepipeline"

  codebuild_role = module.codebuild.codebuild_role

  etl_github   = var.etl_github
  atlas_github = var.atlas_github

  get_secretsmanager_value = local.get_secretsmanager_value
  ecs_task_role_arn        = module.iam.ecs_task_role_arn
  aws                      = local.aws

  ecs_log_group           = local.ecs_log_group
  ecs_task_execution_role = module.iam.ecs_task_execution_role
  codestar_connection     = data.aws_codestarconnections_connection.etl_github
  environment             = var.environment

  codebuild         = module.codebuild.codebuild
  iam               = local.iam
  iam_action_groups = module.iam.iam_action_groups

  ecr_repository         = module.ecr.ecr_repository
  ecs                    = module.ecs.ecs
  docker_image           = var.docker_image
  image_definitions_file = var.image_definitions_file

  ecs_service_name = module.ecs.ecs_service_name

  codepipeline_artifacts = module.storage.codepipeline_artifacts
}
