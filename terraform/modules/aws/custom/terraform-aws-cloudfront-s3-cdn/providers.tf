provider "aws" {
  alias   = "public_dns"
  region  = var.public_dns_region
  profile = var.public_dns_profile
}
