variable "compartment_id" {
  type = string
}
variable "defined_tags" {
  type    = map(string)
  default = {}
}
variable "display_name" {
  description = "Literal repository path when supplied. Omit this input to generate a name from naming_context."
  type        = string
  default     = null
}
variable "freeform_tags" {
  type    = map(string)
  default = {}
}
variable "is_immutable" {
  type    = bool
  default = null
}
variable "is_public" {
  type    = bool
  default = null
}
variable "is_top_level" {
  type    = bool
  default = null
}
variable "multi_region_peers" {
  type    = list(string)
  default = null
}
variable "repository_type" {
  type    = string
  default = null
}
variable "upstream_secret_id" {
  type    = string
  default = null
}
variable "upstream_url" {
  type    = string
  default = null
}
variable "upstream_username" {
  type    = string
  default = null
}
variable "readme" {
  type = list(object({
    content = string,
    format  = string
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
