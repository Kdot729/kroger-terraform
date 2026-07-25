locals {
  ecr_repository = aws_ecr_repository.ecr_repository
  ecr_image_uri  = "${var.aws.account_id}.dkr.ecr.${var.aws.region}.${var.aws.domain}/${local.ecr_repository.name}:${var.docker_image.tag}"
}
