variable "index_document" {
  description = "The name of the index document for the website."
  type        = string
  default     = "index.html"
}

variable "error_document" {
  description = "The name of the error document for the website."
  type        = string
  default     = "404.html"
}

variable "redirect_all_requests_to" {
  description = "Hostname to redirect all requests to. If set, index_document and error_document are ignored."
  type        = string
  default     = ""
}

variable "versioning_enabled" {
  description = "Whether to enable versioning on the S3 bucket."
  type        = bool
  default     = true
}

variable "force_destroy" {
  description = "Whether to force destroy the bucket (including all objects) on deletion."
  type        = bool
  default     = false
}

variable "encryption_enabled" {
  description = "Whether to enable AES256 server-side encryption on the bucket."
  type        = bool
  default     = false
}

variable "allow_ssl_requests_only" {
  description = "Whether to deny all non-HTTPS requests via bucket policy."
  type        = bool
  default     = true
}

variable "logs_enabled" {
  description = "Whether to enable access logging for the website bucket."
  type        = bool
  default     = false
}

variable "logs_standard_transition_days" {
  description = "Number of days before log objects transition to STANDARD_IA storage."
  type        = number
  default     = 30
}

variable "logs_glacier_transition_days" {
  description = "Number of days before log objects transition to GLACIER storage."
  type        = number
  default     = 60
}

variable "logs_expiration_days" {
  description = "Number of days before log objects expire."
  type        = number
  default     = 90
}

variable "cors_allowed_headers" {
  description = "List of headers allowed in CORS requests."
  type        = list(string)
  default     = ["*"]
}

variable "cors_allowed_methods" {
  description = "List of HTTP methods allowed in CORS requests."
  type        = list(string)
  default     = ["GET"]
}

variable "cors_allowed_origins" {
  description = "List of origins allowed to make CORS requests."
  type        = list(string)
  default     = ["*"]
}

variable "cors_expose_headers" {
  description = "List of headers to expose in CORS responses."
  type        = list(string)
  default     = ["ETag"]
}

variable "cors_max_age_seconds" {
  description = "Time in seconds the browser can cache the CORS preflight response."
  type        = number
  default     = 3600
}

variable "parent_zone_id" {
  description = "The Route53 hosted zone ID in which to create a CNAME record. If empty, no DNS record is created."
  type        = string
  default     = ""
}

variable "parent_zone_name" {
  description = "The Route53 hosted zone name used to look up the zone when parent_zone_id is not provided."
  type        = string
  default     = ""
}

variable "replication_source_principal_arns" {
  description = "List of IAM principal ARNs allowed to replicate objects into this bucket."
  type        = list(string)
  default     = []
}

variable "deployment_arns" {
  description = "Map of IAM role ARNs to lists of S3 actions they are allowed to perform. An empty list uses deployment_actions defaults."
  type        = map(list(string))
  default     = {}
}

variable "deployment_actions" {
  description = "Default list of S3 actions granted to deployment_arns entries that have an empty action list."
  type        = list(string)
  default = [
    "s3:PutObject",
    "s3:PutObjectAcl",
    "s3:GetObject",
    "s3:DeleteObject",
    "s3:ListBucket",
    "s3:ListBucketMultipartUploads",
    "s3:GetBucketLocation",
    "s3:AbortMultipartUpload",
  ]
}
