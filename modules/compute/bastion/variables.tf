variable "ami_id" {
  description = "AMI ID for the bastion host."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the bastion host."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the bastion host."
  type        = string
}

variable "security_group_id" {
  description = "Security group ID for the bastion host."
  type        = string
}

variable "iam_instance_profile" {
  description = "IAM instance profile name for the bastion host."
  type        = string
}

variable "tags" {
  description = "Tags to apply to the bastion host."
  type        = map(string)
  default     = {}
}

variable "key_name" {
  description = "SSH key name for the bastion host."
  type        = string
  default     = null
}
