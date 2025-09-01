variable "control_plane_role_name" {
  description = "Name of the control plane IAM role."
  type        = string
}

variable "worker_node_role_name" {
  description = "Name of the worker node IAM role."
  type        = string
}

variable "ssm_role_name" {
  description = "Name of the SSM IAM role."
  type        = string
}
