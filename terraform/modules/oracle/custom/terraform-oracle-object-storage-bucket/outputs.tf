output "approximate_count" {
  value = one(oci_objectstorage_bucket.this[*].approximate_count)
}
output "approximate_size" {
  value = one(oci_objectstorage_bucket.this[*].approximate_size)
}
output "auto_tiering" {
  value = one(oci_objectstorage_bucket.this[*].auto_tiering)
}
output "bucket_id" {
  value = one(oci_objectstorage_bucket.this[*].bucket_id)
}
output "bucket_scope" {
  value = one(oci_objectstorage_bucket.this[*].bucket_scope)
}
output "created_by" {
  value = one(oci_objectstorage_bucket.this[*].created_by)
}
output "defined_tags" {
  value = one(oci_objectstorage_bucket.this[*].defined_tags)
}
output "etag" {
  value = one(oci_objectstorage_bucket.this[*].etag)
}
output "freeform_tags" {
  value = one(oci_objectstorage_bucket.this[*].freeform_tags)
}
output "id" {
  value = one(oci_objectstorage_bucket.this[*].id)
}
output "is_bucket_key_enabled" {
  value = one(oci_objectstorage_bucket.this[*].is_bucket_key_enabled)
}
output "is_read_only" {
  value = one(oci_objectstorage_bucket.this[*].is_read_only)
}
output "kms_key_id" {
  value = one(oci_objectstorage_bucket.this[*].kms_key_id)
}
output "object_events_enabled" {
  value = one(oci_objectstorage_bucket.this[*].object_events_enabled)
}
output "object_lifecycle_policy_etag" {
  value = one(oci_objectstorage_bucket.this[*].object_lifecycle_policy_etag)
}
output "replication_enabled" {
  value = one(oci_objectstorage_bucket.this[*].replication_enabled)
}
output "storage_tier" {
  value = one(oci_objectstorage_bucket.this[*].storage_tier)
}
output "time_created" {
  value = one(oci_objectstorage_bucket.this[*].time_created)
}
output "versioning" {
  value = one(oci_objectstorage_bucket.this[*].versioning)
}
output "label_id" { value = module.label.id }
output "label_tags" { value = module.label.tags }
output "label_context" { value = module.label.context }

output "name" {
  value = one(oci_objectstorage_bucket.this[*].name)
}

output "namespace" {
  value = one(oci_objectstorage_bucket.this[*].namespace)
}
