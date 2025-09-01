resource "aws_iam_policy" "cloudwatch_monitoring" {
  name        = "cks-cloudwatch-monitoring"
  description = "Policy for K8s monitoring tools to access CloudWatch logs and metrics"
  policy      = data.aws_iam_policy_document.cloudwatch_monitoring.json
}

data "aws_iam_policy_document" "cloudwatch_monitoring" {
  statement {
    effect = "Allow"
    actions = [
      "cloudwatch:GetMetricData",
      "cloudwatch:ListMetrics",
      "cloudwatch:GetMetricStatistics",
      "cloudwatch:DescribeAlarms",
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
      "logs:GetLogEvents",
      "logs:FilterLogEvents"
    ]
    resources = ["*"]
  }
  statement {
    effect = "Allow"
    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    resources = ["arn:aws:logs:*:*:log-group:/cks/*"]
  }
}
// IAM Policies module for CKS

resource "aws_iam_policy" "ssm" {
  name        = "cks-ssm-policy"
  description = "Policy for SSM access"
  policy      = data.aws_iam_policy_document.ssm.json
}

data "aws_iam_policy_document" "ssm" {
  statement {
    effect = "Allow"
    actions = [
      "ssm:SendCommand",
      "ssm:DescribeInstanceInformation",
      "ssm:GetCommandInvocation",
      "ssm:ListCommands",
      "ssm:ListCommandInvocations",
      "ssm:StartSession",
      "ssm:TerminateSession",
      "ssm:DescribeSessions",
      "ssm:GetConnectionStatus"
    ]
    resources = ["*"]
  }
}
