output "public_subnets" {
  description = "List of public subnet IDs where resources requiring public network access will be deployed."
  value       = [local.public_subnet_1_id, local.public_subnet_2_id]
}

output "security_group_id" {
  description = "ID of the security group to associate with your ECS tasks or other resources."
  value       = aws_security_group.security_group.id
}

output "rds_security_group_id" {
  description = "Security group for RDS"
  value       = aws_security_group.rds.id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value = [
    aws_subnet.private_subnet_1.id,
    aws_subnet.private_subnet_2.id
  ]
}

output "vpc" {
  value = {
    id   = local.vpc_id
    arn  = aws_vpc.vpc.arn
    cidr = aws_vpc.vpc.cidr_block
  }
}

output "codebuild_security_group" {
  value = {
    id   = aws_security_group.codebuild.id
    arn  = aws_security_group.codebuild.arn
    name = aws_security_group.codebuild.name
  }
}
