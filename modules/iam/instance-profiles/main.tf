// Instance Profiles module for CKS


resource "aws_iam_instance_profile" "control_plane" {
  name = "cks-control-plane-profile"
  role = var.control_plane_role_name
}

resource "aws_iam_instance_profile" "worker_node" {
  name = "cks-worker-node-profile"
  role = var.worker_node_role_name
}

resource "aws_iam_instance_profile" "ssm" {
  name = "cks-ssm-profile"
  role = var.ssm_role_name
}
