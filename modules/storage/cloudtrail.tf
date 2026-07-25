resource "aws_iam_role_policy" "cloudtrail_cloudwatch_logs_policy" {
  name = "CloudTrailCloudWatchLogsPolicy"
  role = aws_iam_role.cloudtrail_cloudwatch_role.id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "AllowCloudTrailWriteCloudWatchLogs"
        Effect = var.iam.policy.effect
        Action = concat(
          [
            "logs:CreateLogStream",
            "logs:PutLogEvents",
          ],
          var.iam_action_groups.logs.describe
        )
        Resource = local.all_codepipeline_cloudtrail_logs_arn
      }
    ]
  })
}

resource "aws_iam_role" "cloudtrail_cloudwatch_role" {
  name = "CloudTrailCloudWatchRole"

  assume_role_policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "AllowCloudTrailAssumeRole"
        Effect = var.iam.policy.effect
        Principal = {
          Service = "cloudtrail.${var.aws.domain}"
        }
        Action = var.iam.actions.assume_role
      }
    ]
  })
}
