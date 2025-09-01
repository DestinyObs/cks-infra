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
variable "project" {
  description = "Project name or alias."
  type        = string
  default     = "cks-infra"
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.10.0.0/16"
}

variable "instance_tenancy" {
  description = "The allowed tenancy of instances launched into the VPC (default: default)."
  type        = string
  default     = "default"
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {
    Owner   = "networking-team"
    Purpose = "kaas-dev"
  }
}
variable "aws_region" {
  description = "AWS region to deploy resources."
  type        = string
}


variable "control_plane_instance_type" {
  description = "Instance type for the control plane node."
  type        = string
  default     = "t3.medium"
}


variable "worker_node_instance_type" {
  description = "Instance type for the worker nodes."
  type        = string
  default     = "t3.medium"
}


variable "bastion_instance_type" {
  description = "Instance type for the bastion host."
  type        = string
  default     = "t3.micro"
}
