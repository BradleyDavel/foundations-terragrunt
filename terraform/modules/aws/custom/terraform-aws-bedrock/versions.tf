terraform {
  required_version = ">= 1.5.0"

  required_providers {
    null = {
      source  = "hashicorp/null"
      version = ">= 3.0.0"
    }
    aws = {
      source = "hashicorp/aws"
      # AWS provider >= 6.56 supports the Bedrock resources used here, including managed knowledge bases.
      version = ">= 6.56.0"
    }
  }
}
