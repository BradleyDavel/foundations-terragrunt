# Upstream: https://github.com/cloudposse/terraform-aws-ecs-cluster/tree/v2.0.1
# Commit: 2fb65f6f79587c087c767599d2057b35393f12ce
terraform {
  required_version = ">= 1.3"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0.0"
    }
  }
}
