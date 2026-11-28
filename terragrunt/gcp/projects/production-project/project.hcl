locals {
  gcp_project_name   = "Production Project"
  gcp_project_id     = "<project-id>"
  gcp_project_number = "<project-number>"
  # Optional existing identity; null uses local Application Default Credentials.
  gcp_service_account = null
}
