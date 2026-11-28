output "arn" {
  value = try(aws_cloudformation_stack.this[0].outputs["Arn"], null)
}
output "connection_id" {
  value = try(aws_cloudformation_stack.this[0].outputs["ConnectionId"], null)
}
output "shared_id" {
  value = try(aws_cloudformation_stack.this[0].outputs["SharedId"], null)
}
output "state" {
  value = try(aws_cloudformation_stack.this[0].outputs["State"], null)
}
output "label_id" {
  value = module.this.id
}
