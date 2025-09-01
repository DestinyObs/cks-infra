variable "project" {
  description = "Project name or alias."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}

variable "instance_tenancy" {
  description = "The allowed tenancy of instances launched into the VPC (default: default)."
  type        = string
  default     = "default"
}
