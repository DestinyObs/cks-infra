output "cloudwatch_monitoring_policy_arn" {
  value = aws_iam_policy.cloudwatch_monitoring.arn
}
output "ssm_policy_arn" {
  value = aws_iam_policy.ssm.arn
}
