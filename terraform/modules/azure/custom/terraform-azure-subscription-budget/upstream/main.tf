data "azurerm_subscription" "current" {}
resource "azurerm_consumption_budget_subscription" "this" {
  name            = var.name
  subscription_id = data.azurerm_subscription.current.id
  amount          = var.amount
  time_grain      = "Monthly"
  time_period {
    start_date = var.start_date
    end_date   = var.end_date
  }
  dynamic "notification" {
    for_each = var.notifications
    content {
      enabled        = true
      operator       = "GreaterThanOrEqualTo"
      threshold      = notification.value.threshold
      threshold_type = notification.value.threshold_type
      contact_emails = notification.value.contact_emails
      contact_groups = notification.value.contact_groups
    }
  }
}
