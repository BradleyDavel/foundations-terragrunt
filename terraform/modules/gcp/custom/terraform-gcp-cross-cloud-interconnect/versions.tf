terraform {
  required_version = ">= 1.12.2, < 2.0"
  required_providers {
    google-beta = {
      source  = "hashicorp/google-beta"
      version = ">= 7.46, < 8.0"
    }
  }
}
