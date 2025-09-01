variable "cloudwatch_monitoring_policy_arn" {
  description = "ARN of the CloudWatch monitoring policy to attach to K8s roles."
  type        = string
}
variable "project" {
  description = "Project name or alias."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)."
  type        = string
}

variable "ssm_policy_arn" {
  description = "ARN of the SSM policy to attach to the SSM role."
  type        = string
}
