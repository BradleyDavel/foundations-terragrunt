output "bucket_id" {
  description = "The name of the S3 bucket."
  value       = aws_s3_bucket.default.id
}

output "bucket_arn" {
  description = "The ARN of the S3 bucket."
  value       = aws_s3_bucket.default.arn
}

output "bucket_domain_name" {
  description = "The bucket domain name."
  value       = aws_s3_bucket.default.bucket_domain_name
}

output "bucket_regional_domain_name" {
  description = "The bucket region-specific domain name."
  value       = aws_s3_bucket.default.bucket_regional_domain_name
}

output "website_endpoint" {
  description = "The website endpoint of the S3 bucket."
  value       = aws_s3_bucket_website_configuration.default.website_endpoint
}

output "website_domain" {
  description = "The domain of the S3 website endpoint."
  value       = aws_s3_bucket_website_configuration.default.website_domain
}
