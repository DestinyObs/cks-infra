output "control_plane_instance_profile_arn" {
  value = aws_iam_instance_profile.control_plane.arn
}

output "worker_node_instance_profile_arn" {
  value = aws_iam_instance_profile.worker_node.arn
}

output "ssm_instance_profile_arn" {
  value = aws_iam_instance_profile.ssm.arn
}
