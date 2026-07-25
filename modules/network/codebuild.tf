resource "aws_security_group" "codebuild" {
  name        = "${var.docker_image.repository_name}-codebuild-sg"
  description = "Security group for CodeBuild running Atlas migrations"
  vpc_id      = local.vpc_id

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
