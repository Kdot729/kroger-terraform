output "all_codepipeline_cloudtrail_logs_arn" {
  description = "List of ARNs for all CloudTrail log resources associated with AWS CodePipeline."
  value       = local.all_codepipeline_cloudtrail_logs_arn
}

output "cloudtrail_bucket_id" {
  description = "ID of the S3 bucket where AWS CloudTrail delivers log files."
  value       = local.cloudtrail_bucket_id
}

output "cloudtrail_s3_bucket_policy" {
  description = "The CloudTrail S3 bucket policy details."
  value = {
    bucket = aws_s3_bucket_policy.cloudtrail_bucket_policy.bucket
    policy = aws_s3_bucket_policy.cloudtrail_bucket_policy.policy
  }
}

output "codepipeline_artifacts" {
  description = "S3 bucket info for CodePipeline artifacts."
  value = {
    arn    = aws_s3_bucket.codepipeline_artifacts.arn
    bucket = aws_s3_bucket.codepipeline_artifacts.bucket
  }
}
