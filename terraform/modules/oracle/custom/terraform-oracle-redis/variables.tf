variable "backup_id" {
  type    = string
  default = null
}
variable "cluster_mode" {
  type    = string
  default = null
}
variable "compartment_id" {
  type = string
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "display_name" {
  type    = string
  default = null
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "node_count" {
  type = number
}
variable "node_memory_in_gbs" {
  type = number
}
variable "nsg_ids" {
  type    = set(string)
  default = null
}
variable "oci_cache_config_set_id" {
  type    = string
  default = null
}
variable "primary_cluster_id" {
  type    = string
  default = null
}
variable "security_attributes" {
  type    = map(string)
  default = null
}
variable "shard_count" {
  type    = number
  default = null
}
variable "software_version" {
  type = string
}
variable "subnet_id" {
  type = string
}
variable "import_from_object_storage_details" {
  type = list(object({
    bucket    = string,
    namespace = string,
    objects = list(object({
      object = string
    }))
  }))
  default = []
}
variable "timeouts" {
  type = object({
    create = optional(string),
    delete = optional(string),
    update = optional(string)
  })
  default = null
}
variable "naming_context" {
  description = "Cloud Posse naming context. Set enabled=false to skip resources. Native collection keys and explicit names stay literal."
  type        = any
  default     = {}
  nullable    = false
}
