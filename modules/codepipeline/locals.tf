locals {
  codepipeline_bucket_name = var.codepipeline_artifacts.bucket

  codepipeline_bucket_arn = "arn:aws:s3:::${local.codepipeline_bucket_name}"
  codepipeline_object_arn = "arn:aws:s3:::${local.codepipeline_bucket_name}/*"

  ecs_logs = [
    for suffix in ["", ":*"] :
    "arn:aws:logs:${var.aws.region}:${var.aws.account_id}:log-group:/${var.ecs_log_group}/${var.docker_image.repository_name}${suffix}"
  ]
  codepipeline_name = "${var.docker_image.repository_name}-pipeline"
}
