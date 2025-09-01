output "k8s_log_group_arn" {
  value = aws_cloudwatch_log_group.k8s.arn
}

output "system_log_group_arn" {
  value = aws_cloudwatch_log_group.system.arn
}
