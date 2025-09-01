output "control_plane_role_arn" {
  value = aws_iam_role.control_plane.arn
}

output "worker_node_role_arn" {
  value = aws_iam_role.worker_node.arn
}

output "ssm_role_arn" {
  value = aws_iam_role.ssm.arn
}
