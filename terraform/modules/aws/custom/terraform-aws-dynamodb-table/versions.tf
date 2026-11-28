terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source = "hashicorp/aws"
      # deletion_protection_enabled on aws_dynamodb_table landed in 4.60.
      version = ">= 5.0"
    }
  }
}
