locals {
  gcp_project_name   = "Shared Project"
  gcp_project_id     = "<project-id>"
  gcp_project_number = "<project-number>"
  # Optional existing identity; null uses local Application Default Credentials.
  gcp_service_account = null

  # Existing state bucket in the shared project; replace before init.
  state_bucket_name = "<state-bucket-name>"
}
