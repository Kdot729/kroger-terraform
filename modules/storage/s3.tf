resource "aws_s3_bucket" "codepipeline_artifacts" {
  bucket        = local.codepipeline_artifact_bucket_name
  force_destroy = true

  tags = {
    Name        = local.codepipeline_artifact_bucket_name
    Description = "CodePipeline artifacts bucket for ${var.docker_image.repository_name}"
  }
}

resource "aws_s3_bucket_versioning" "codepipeline_artifacts" {
  bucket = aws_s3_bucket.codepipeline_artifacts.id
  versioning_configuration { status = "Enabled" }
}

resource "aws_s3_bucket_lifecycle_configuration" "codepipeline_artifacts_lifecycle" {
  bucket = aws_s3_bucket.codepipeline_artifacts.id

  rule {
    id     = "expire-objects"
    status = "Enabled"

    filter { prefix = "" }

    expiration { days = 1 }

    noncurrent_version_expiration { noncurrent_days = 1 }
  }
}

resource "aws_s3_bucket_ownership_controls" "codepipeline_artifacts" {
  bucket = aws_s3_bucket.codepipeline_artifacts.id

  rule { object_ownership = "BucketOwnerEnforced" }
}

resource "aws_s3_bucket" "cloudtrail_bucket" {
  bucket        = local.cloudtrail_s3_bucket_name
  force_destroy = true

  tags = { Name = local.cloudtrail_s3_bucket_name }
}

resource "aws_s3_bucket_policy" "cloudtrail_bucket_policy" {
  bucket = local.cloudtrail_bucket_id

  policy = jsonencode({
    Version = var.iam.policy.version
    Statement = [
      {
        Sid    = "AWSCloudTrailAclCheck"
        Effect = var.iam.policy.effect
        Principal = {
          Service = "cloudtrail.${var.aws.domain}"
        }
        Action   = "s3:GetBucketAcl"
        Resource = aws_s3_bucket.cloudtrail_bucket.arn
      },
      {
        Sid    = "AWSCloudTrailWrite"
        Effect = var.iam.policy.effect
        Principal = {
          Service = "cloudtrail.${var.aws.domain}"
        }
        Action   = var.iam.actions.s3_write
        Resource = "${aws_s3_bucket.cloudtrail_bucket.arn}/*"
        Condition = {
          StringEquals = {
            "s3:x-amz-acl" = "bucket-owner-full-control"
          }
        }
      }
    ]
  })
}

resource "aws_s3_bucket_public_access_block" "cloudtrail_bucket_pab" {
  bucket = local.cloudtrail_bucket_id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
