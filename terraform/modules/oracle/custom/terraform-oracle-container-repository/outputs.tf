output "billable_size_in_gbs" {
  value = one(oci_artifacts_container_repository.this[*].billable_size_in_gbs)
}
output "created_by" {
  value = one(oci_artifacts_container_repository.this[*].created_by)
}
output "defined_tags" {
  value = one(oci_artifacts_container_repository.this[*].defined_tags)
}
output "freeform_tags" {
  value = one(oci_artifacts_container_repository.this[*].freeform_tags)
}
output "id" {
  value = one(oci_artifacts_container_repository.this[*].id)
}
output "image_count" {
  value = one(oci_artifacts_container_repository.this[*].image_count)
}
output "is_immutable" {
  value = one(oci_artifacts_container_repository.this[*].is_immutable)
}
output "is_public" {
  value = one(oci_artifacts_container_repository.this[*].is_public)
}
output "is_top_level" {
  value = one(oci_artifacts_container_repository.this[*].is_top_level)
}
output "layer_count" {
  value = one(oci_artifacts_container_repository.this[*].layer_count)
}
output "layers_size_in_bytes" {
  value = one(oci_artifacts_container_repository.this[*].layers_size_in_bytes)
}
output "multi_region_peers" {
  value = one(oci_artifacts_container_repository.this[*].multi_region_peers)
}
output "namespace" {
  value = one(oci_artifacts_container_repository.this[*].namespace)
}
output "repository_type" {
  value = one(oci_artifacts_container_repository.this[*].repository_type)
}
output "state" {
  value = one(oci_artifacts_container_repository.this[*].state)
}
output "system_tags" {
  value = one(oci_artifacts_container_repository.this[*].system_tags)
}
output "time_created" {
  value = one(oci_artifacts_container_repository.this[*].time_created)
}
output "time_last_pushed" {
  value = one(oci_artifacts_container_repository.this[*].time_last_pushed)
}
output "upstream_secret_id" {
  value = one(oci_artifacts_container_repository.this[*].upstream_secret_id)
}
output "upstream_url" {
  value = one(oci_artifacts_container_repository.this[*].upstream_url)
}
output "upstream_username" {
  value = one(oci_artifacts_container_repository.this[*].upstream_username)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "display_name" {
  value = one(oci_artifacts_container_repository.this[*].display_name)
}
