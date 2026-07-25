output "codebuild_role" {
  description = "CodeBuild IAM role details"

  value = {
    name = local.codebuild_role.name
    arn  = local.codebuild_role.arn
    id   = local.codebuild_role.id
  }
}

output "codebuild" {
  value = {
    id   = aws_codebuild_project.codebuild.id
    arn  = aws_codebuild_project.codebuild.arn
    name = aws_codebuild_project.codebuild.name
  }
}
