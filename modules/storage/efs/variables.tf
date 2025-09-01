variable "project" {
  description = "Project name or alias."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)."
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
}

variable "subnet_ids" {
  description = "List of subnet IDs for EFS mount targets."
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID for EFS mount targets."
  type        = string
}
