variable "environment" {
  description = "Environment name (e.g., dev, prod)."
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
}

variable "instance_ids" {
  description = "List of EC2 Instance IDs for metric alarms."
  type        = list(string)
}
