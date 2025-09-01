variable "environment" {
  description = "Environment name (e.g., dev, prod)."
  type        = string
}

variable "monthly_limit" {
  description = "Monthly budget limit in USD."
  type        = string
}

variable "start_date" {
  description = "Budget start date (YYYY-MM-DD)."
  type        = string
}

variable "alert_emails" {
  description = "List of email addresses for budget alerts."
  type        = list(string)
}
