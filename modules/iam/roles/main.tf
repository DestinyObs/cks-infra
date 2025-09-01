# Attach CloudWatch monitoring policy to control plane and worker node roles
resource "aws_iam_role_policy_attachment" "control_plane_cloudwatch_monitoring" {
  role       = aws_iam_role.control_plane.name
  policy_arn = var.cloudwatch_monitoring_policy_arn
}

resource "aws_iam_role_policy_attachment" "worker_node_cloudwatch_monitoring" {
  role       = aws_iam_role.worker_node.name
  policy_arn = var.cloudwatch_monitoring_policy_arn
}
// IAM Roles module for CKS


resource "aws_iam_role" "control_plane" {
  name = "${var.project}-${var.environment}-control-plane-role"
  assume_role_policy = data.aws_iam_policy_document.control_plane_assume.json
  tags = {
    Name = "${var.project}-${var.environment}-control-plane-role"
  }
}

data "aws_iam_policy_document" "control_plane_assume" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "worker_node" {
  name = "${var.project}-${var.environment}-worker-node-role"
  assume_role_policy = data.aws_iam_policy_document.worker_node_assume.json
  tags = {
    Name = "${var.project}-${var.environment}-worker-node-role"
  }
}

data "aws_iam_policy_document" "worker_node_assume" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "ssm" {
  name = "${var.project}-${var.environment}-ssm-role"
  assume_role_policy = data.aws_iam_policy_document.ssm_assume.json
  tags = {
    Name = "${var.project}-${var.environment}-ssm-role"
  }
}

# Attach SSM policy
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ssm.name
  policy_arn = var.ssm_policy_arn
}

# Attach EC2/K8s policies to control plane and worker node roles
resource "aws_iam_policy" "control_plane" {
  name        = "cks-control-plane-policy"
  description = "Policy for Kubernetes control plane EC2 permissions"
  policy      = data.aws_iam_policy_document.control_plane.json
}

data "aws_iam_policy_document" "control_plane" {
  statement {
    effect = "Allow"
    actions = [
      # EC2
      "ec2:Describe*",
      "ec2:AttachVolume",
      "ec2:DetachVolume",
      "ec2:CreateTags",
      "ec2:DeleteTags",
      # EBS
      "ec2:CreateVolume",
      "ec2:DeleteVolume",
      "ec2:ModifyVolume",
      # ECR
      "ecr:GetAuthorizationToken",
      "ecr:BatchCheckLayerAvailability",
      "ecr:GetDownloadUrlForLayer",
      "ecr:BatchGetImage",
      # CloudWatch
      "cloudwatch:PutMetricData",
      # ELB
      "elasticloadbalancing:*",
      # Autoscaling
      "autoscaling:Describe*"
    ]
    resources = ["*"]
  }
  statement {
    effect = "Allow"
    actions = [
      "iam:PassRole"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy_attachment" "control_plane" {
  role       = aws_iam_role.control_plane.name
  policy_arn = aws_iam_policy.control_plane.arn
}

resource "aws_iam_policy" "worker_node" {
  name        = "cks-worker-node-policy"
  description = "Policy for Kubernetes worker node EC2 permissions"
  policy      = data.aws_iam_policy_document.worker_node.json
}

data "aws_iam_policy_document" "worker_node" {
  statement {
    effect = "Allow"
    actions = [
      # EC2
      "ec2:Describe*",
      "ec2:AttachVolume",
      "ec2:DetachVolume",
      "ec2:CreateTags",
      "ec2:DeleteTags",
      # EBS
      "ec2:CreateVolume",
      "ec2:DeleteVolume",
      "ec2:ModifyVolume",
      # ECR
      "ecr:GetAuthorizationToken",
      "ecr:BatchCheckLayerAvailability",
      "ecr:GetDownloadUrlForLayer",
      "ecr:BatchGetImage",
      # CloudWatch
      "cloudwatch:PutMetricData",
      # Autoscaling
      "autoscaling:Describe*"
    ]
    resources = ["*"]
  }
  statement {
    effect = "Allow"
    actions = [
      "iam:PassRole"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy_attachment" "worker_node" {
  role       = aws_iam_role.worker_node.name
  policy_arn = aws_iam_policy.worker_node.arn
}

data "aws_iam_policy_document" "ssm_assume" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}
