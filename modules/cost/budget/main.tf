resource "aws_budgets_budget" "monthly" {
  name              = "cks-${var.environment}-monthly-budget"
  budget_type       = "COST"
  limit_amount      = var.monthly_limit
  limit_unit        = "USD"
  time_unit         = "MONTHLY"
  cost_types {
    include_tax = true
  }
  time_period_start = var.start_date
  notification {
    comparison_operator = "GREATER_THAN"
    notification_type   = "ACTUAL"
    threshold           = 80
    threshold_type      = "PERCENTAGE"
    subscriber_email_addresses = var.alert_emails
  }
}
