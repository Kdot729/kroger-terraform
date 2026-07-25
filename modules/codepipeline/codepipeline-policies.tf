resource "aws_iam_role_policy" "codepipeline_policy" {
  name = "CodePipelinePolicy"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "CodePipelineStartAndReadPipeline"
        Effect = var.iam.policy.effect
        Action = [
          "codepipeline:StartPipelineExecution",
          "codepipeline:GetPipeline",
          "codepipeline:GetPipelineState",
          "codepipeline:GetPipelineExecution",
          "codepipeline:ListPipelineExecutions"
        ]
        Resource = aws_codepipeline.pipeline.arn
      },
      {
        Sid    = "ReadCloudWatchLogs"
        Effect = var.iam.policy.effect
        Action = concat(
          [
            "logs:GetLogEvents",
            "logs:FilterLogEvents"
          ],
          var.iam_action_groups.logs.describe
        )
        Resource = [
          "arn:aws:logs:${var.aws.region}:${var.aws.account_id}:log-group:/aws/codepipeline/${local.codepipeline_name}:*",
          "arn:aws:logs:${var.aws.region}:${var.aws.account_id}:log-group:/aws/codebuild/${var.codebuild.name}:*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy" "codepipeline_ecs_deploy_policy" {
  name = "CodePipelineECSDeployPolicy"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "ClusterDescribeAll"
        Effect = var.iam.policy.effect
        Action = [
          "ecs:ListClusters",
          "ecs:DescribeClusters"
        ]
        Resource = "*"
      },
      {
        Sid    = "ServiceOperate"
        Effect = var.iam.policy.effect
        Action = concat(
          var.iam_action_groups.ecs.read,
          [
            "ecs:UpdateService"
          ]
        )
        Resource = [
          var.ecs.arn,
          "arn:aws:ecs:${var.aws.region}:${var.aws.account_id}:service/${var.ecs.name}/${var.ecs_service_name}"
        ]
      },
      {
        Sid    = "TaskDefManage"
        Effect = var.iam.policy.effect
        Action = [
          "ecs:RegisterTaskDefinition",
          "ecs:DeregisterTaskDefinition",
          "ecs:ListTaskDefinitions",
          "ecs:DescribeTaskDefinition"
        ]
        Resource = "*"
      },
      {
        Sid    = "TagTaskDef"
        Effect = var.iam.policy.effect
        Action = [
          "ecs:TagResource"
        ]
        Resource = "*"
      },
      {
        Sid      = "TaskInspect"
        Effect   = var.iam.policy.effect
        Action   = var.iam_action_groups.ecs.read
        Resource = "*"
      },
      {
        Sid    = "AllowPassRole"
        Effect = var.iam.policy.effect
        Action = "iam:PassRole"
        Resource = [
          var.ecs_task_execution_role.arn,
          var.ecs_task_role_arn
        ]
        Condition = {
          StringEquals = {
            "iam:PassedToService" = "ecs-tasks.${var.aws.domain}"
          }
        }
      },
      {
        Sid    = "CloudWatchLogs"
        Effect = var.iam.policy.effect
        Action = concat(
          [
            "logs:FilterLogEvents",
            "logs:GetLogEvents"
          ],
          var.iam_action_groups.logs.create,
          var.iam_action_groups.logs.write,
          var.iam_action_groups.logs.describe
        )
        Resource = concat(
          local.ecs_logs,
          [
            for resource in ["codebuild", "codepipeline"] :
            "arn:aws:logs:${var.aws.region}:${var.aws.account_id}:log-group:/aws/${resource}/*"
          ]
        )
      }
    ]
  })
}

resource "aws_iam_role_policy" "codepipeline_s3_policy" {
  name = "CodepipelineS3Policy"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid      = "S3ListBucket"
        Effect   = var.iam.policy.effect
        Action   = var.iam.actions.s3_list
        Resource = local.codepipeline_bucket_arn
      },
      {
        Sid    = "S3ObjectAccess"
        Effect = var.iam.policy.effect
        Action = concat(
          var.iam.actions.s3_read,
          var.iam.actions.s3_write,
          ["s3:GetObjectVersion"]
        )
        Resource = local.codepipeline_object_arn
      }
    ]
  })
}

resource "aws_iam_role_policy" "codepipeline_codebuild_policy" {
  name = "CodepipelineCodebuildPolicy"
  role = aws_iam_role.codepipeline_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "CodeBuildAccessBuilds"
        Effect = var.iam.policy.effect
        Action = [
          "codebuild:StartBuild",
          "codebuild:BatchGetBuilds"
        ]
        Resource = var.codebuild.arn
      }
    ]
  })
}
