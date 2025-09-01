variable "project" {
  description = "Project name or alias."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)."
  type        = string
}

variable "vpc_id" {
  description = "The VPC ID to associate subnets with."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets."
  type        = list(string)
}

variable "public_azs" {
  description = "List of AZs for public subnets."
  type        = list(string)
}

variable "private_azs" {
  description = "List of AZs for private subnets."
  type        = list(string)
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
