resource "aws_cloudwatch_log_group" "codepipeline_cloudtrail_logs" {
  name              = "/aws/cloudtrail/codepipeline-events"
  retention_in_days = 1
}

resource "aws_cloudtrail" "codepipeline_trail" {
  name                          = "codepipeline-api-trail"
  s3_bucket_name                = local.cloudtrail_bucket_id
  include_global_service_events = true
  is_multi_region_trail         = false
  enable_log_file_validation    = false

  cloud_watch_logs_group_arn = local.all_codepipeline_cloudtrail_logs_arn
  cloud_watch_logs_role_arn  = aws_iam_role.cloudtrail_cloudwatch_role.arn

  event_selector {
    read_write_type           = "All"
    include_management_events = true
  }

  depends_on = [
    aws_s3_bucket_policy.cloudtrail_bucket_policy
  ]
}
