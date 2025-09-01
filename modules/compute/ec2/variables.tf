variable "ami_id" {
  description = "AMI ID for the EC2 instance."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the instance."
  type        = string
}

variable "security_group_ids" {
  description = "List of security group IDs."
  type        = list(string)
}

variable "iam_instance_profile" {
  description = "IAM instance profile name."
  type        = string
}

variable "key_name" {
  description = "SSH key name (optional)."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the instance."
  type        = map(string)
  default     = {}
}
