locals {
  iam_action_groups = {
    logs = {
      create   = ["logs:CreateLogGroup", "logs:CreateLogStream"]
      write    = ["logs:PutLogEvents"]
      describe = ["logs:DescribeLogGroups", "logs:DescribeLogStreams"]
    }

    ecs = {
      read = ["ecs:ListServices", "ecs:DescribeServices"]
    }

    ecr = {
      pull = [
        "ecr:GetDownloadUrlForLayer",
        "ecr:BatchCheckLayerAvailability",
        "ecr:BatchGetImage"
      ]

      push = [
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:PutImage"
      ]

      describe = [
        "ecr:DescribeRepositories",
        "ecr:DescribeImages"
      ]
    }
  }
}
