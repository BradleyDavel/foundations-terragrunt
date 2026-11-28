# Upstream: https://github.com/cloudposse/terraform-aws-ecs-alb-service-task/tree/v1.0.0
# Commit: 3257ea5cc24eb4f39a3c134828951530b2c3e225
terraform {
  required_version = ">= 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.4"
    }
  }
}
