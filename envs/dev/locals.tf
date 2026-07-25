locals {
  ecs_log_group = "ecs_log_group"
  iam = {
    policy = {
      version = "2012-10-17"
      effect  = "Allow"
    }

    actions = {
      assume_role = "sts:AssumeRole"
      s3_read = [
        "s3:GetObject",
        "s3:GetObjectAcl"
      ]

      s3_write = [
        "s3:PutObject",
        "s3:PutObjectAcl"
      ]

      s3_read_write = [
        "s3:GetObject",
        "s3:GetObjectAcl",
        "s3:PutObject",
        "s3:PutObjectAcl"
      ]

      s3_list = [
        "s3:ListBucket"
      ]
    }
  }
  get_secretsmanager_value = "secretsmanager:GetSecretValue"

  aws = {
    account_id = data.aws_caller_identity.current.account_id
    region     = data.aws_region.current.name
    domain     = "amazonaws.com"
  }
}
