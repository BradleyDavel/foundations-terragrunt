output "id" {
  description = "The ID of the REST API"
  value       = module.this.enabled ? aws_api_gateway_rest_api.this[0].id : null
}

output "root_resource_id" {
  description = "The resource ID of the REST API's root"
  value       = module.this.enabled ? aws_api_gateway_rest_api.this[0].root_resource_id : null
}

output "created_date" {
  description = "The date the REST API was created"
  value       = module.this.enabled ? aws_api_gateway_rest_api.this[0].created_date : null
}

output "execution_arn" {
  description = <<EOF
    The execution ARN part to be used in lambda_permission's source_arn when allowing API Gateway to invoke a Lambda 
    function, e.g., arn:aws:execute-api:eu-west-2:123456789012:z4675bid1j, which can be concatenated with allowed stage, 
    method and resource path.The ARN of the Lambda function that will be executed.
    EOF
  value       = module.this.enabled ? aws_api_gateway_rest_api.this[0].execution_arn : null
}

output "arn" {
  description = "The ARN of the REST API"
  value       = module.this.enabled ? aws_api_gateway_rest_api.this[0].arn : null
}

output "invoke_url" {
  description = "The URL to invoke the REST API"
  value       = module.this.enabled ? aws_api_gateway_stage.this[0].invoke_url : null
}

output "custom_domain_name" {
  description = "The API Gateway custom domain name"
  value       = local.custom_domain_enabled ? aws_api_gateway_domain_name.this[0].domain_name : null
}

output "custom_domain_target_domain_name" {
  description = "The DNS target for the API Gateway custom domain"
  value       = local.custom_domain_target_dns_name
}

output "custom_domain_target_zone_id" {
  description = "The Route53 hosted zone ID for the API Gateway custom domain target"
  value       = local.custom_domain_target_zone_id
}

output "route53_record_fqdn" {
  description = "The FQDN of the Route53 custom domain record"
  value       = local.route53_record_enabled ? aws_route53_record.custom_domain[0].fqdn : null
}

output "stage_arn" {
  description = "The ARN of the gateway stage"
  value       = module.this.enabled ? aws_api_gateway_stage.this[0].arn : null
}

output "vpc_link_id" {
  description = "The ID of the VPC link v2 private_routes use"
  value       = local.vpc_link_enabled ? aws_apigatewayv2_vpc_link.this[0].id : null
}

output "vpc_link_security_group_id" {
  description = "The ID of the VPC link's security group, for load balancer ingress rules"
  value       = local.vpc_link_enabled ? aws_security_group.vpc_link[0].id : null
}

output "log_group_name" {
  description = "The ARN of the Cloudwatch log group"
  value       = local.create_log_group ? module.cloudwatch_log_group.log_group_name : null
}
