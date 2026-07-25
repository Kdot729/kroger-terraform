locals {
  all_codepipeline_cloudtrail_logs_arn = "${aws_cloudwatch_log_group.codepipeline_cloudtrail_logs.arn}:*"
  cloudtrail_bucket_id                 = aws_s3_bucket.cloudtrail_bucket.id
  cloudtrail_codepipeline_trail_arn    = "arn:aws:cloudtrail:${var.aws.region}:${var.aws.account_id}:trail/${local.cloudtrail_bucket_id}"
  codepipeline_artifact_bucket_name    = "${var.docker_image.repository_name}-codepipeline-artifacts"
  cloudtrail_s3_bucket_name            = "${var.docker_image.repository_name}-cloudtrail-bucket"
}
