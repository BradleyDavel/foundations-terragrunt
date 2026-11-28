# Cross-cloud dependency path anchor for AWS, Azure, GCP and Oracle.
# Resolve paths from dirname(find_in_parent_folders("cloud.hcl")); provider configuration lives in each cloud's root.hcl.
# Keep interconnect activation-key dependencies one-way to avoid cycles.
