output "sns_topic_arn" {
  value       = local.sns_topic_arn
  description = "SNS topic ARN used for AWS Budgets notifications."
}

output "budget_arns" {
  value       = { for key, budget in aws_budgets_budget.default : key => budget.arn }
  description = "AWS Budgets budget ARNs."
}

output "budget_action_ids" {
  value       = { for key, action in aws_budgets_budget_action.iam : key => action.action_id }
  description = "AWS Budgets action IDs, keyed by budget."
}

output "budget_action_policy_arns" {
  value       = { for key, policy in aws_iam_policy.budget_action : key => policy.arn }
  description = "Customer managed policies the budget actions attach, keyed by budget."
}

output "budget_action_target_roles" {
  value       = { for key, roles in data.aws_iam_roles.budget_action_targets : key => sort(tolist(roles.names)) }
  description = "IAM role names each budget action attaches its policy to, as resolved at plan time."
}

output "budget_action_execution_role_arn" {
  value       = try(aws_iam_role.budget_action[0].arn, null)
  description = "Role AWS Budgets assumes to run the budget actions."
}
