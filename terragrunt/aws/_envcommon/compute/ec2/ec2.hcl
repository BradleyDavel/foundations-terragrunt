locals {
  base_source_url  = "${get_repo_root()}//terraform/modules/aws/cloudposse/terraform-aws-ec2-instance"
  account_vars     = read_terragrunt_config(find_in_parent_folders("account.hcl", "account.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl", "region.hcl"))
  environment_vars = read_terragrunt_config(find_in_parent_folders("environment.hcl", "environment.hcl"))
  product_vars     = read_terragrunt_config(find_in_parent_folders("product.hcl", "product.hcl"))
}

dependency "vpc" {
  config_path = "${dirname(find_in_parent_folders("product.hcl"))}/shared/network/vpc/main"
}



inputs = {
  vpc_id      = dependency.vpc.outputs.vpc_id
  region      = local.region_vars.locals.aws_region
  dns_zone_id = dependency.vpc.outputs.private_zone_id

  # -----------------------
  # Instance Basics
  # -----------------------
  instance_type = "t3.micro"              # Override as needed
  ami           = "ami-03f3a22c5f8f5ef58" # Amazon Linux 2 (x86)
  ami_owner     = "aws"

  # -----------------------
  # Networking
  # -----------------------
  associate_public_ip_address = false
  assign_eip_address          = false
  private_ip                  = null
  secondary_private_ips       = []
  source_dest_check           = true
  user_data                   = ""

  # -----------------------
  # SSH / Key Access
  # -----------------------
  ssh_key_pair = null # Set only if you need SSH

  # -----------------------
  # IAM / SSM
  # -----------------------
  instance_profile_enabled  = true
  instance_profile          = ""
  ssm_patch_manager_enabled = false

  permissions_boundary_arn = ""

  # -----------------------
  # Security Group
  # -----------------------
  security_group_enabled         = true
  security_group_use_name_prefix = false
  security_group_description     = "generic-ec2-sg"

  security_group_rules = [
    # Full outbound traffic (default for internal EC2)
    {
      type        = "egress"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow all outbound traffic"
    }
  ]



  # -------------------------------------------------------------
  # -------------------- Optional Future Settings ----------------
  # -------------------------------------------------------------

  # --- Extra Controls ---
  # force_detach_ebs              = false
  # stop_ec2_before_detaching_vol = false

  # # Additional private IPs
  # additional_ips_count = 0
}

