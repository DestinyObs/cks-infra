// Security Groups module for CKS
// - Control plane, worker nodes, bastion


resource "aws_security_group" "control_plane" {
  name        = "cks-control-plane"
  description = "Control plane security group"
  vpc_id      = var.vpc_id

  // Example: allow K8s API from bastion
  ingress {
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] // Replace with bastion or admin IPs in prod
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cks-control-plane"
  }
}

resource "aws_security_group" "worker_nodes" {
  name        = "cks-worker-nodes"
  description = "Worker nodes security group"
  vpc_id      = var.vpc_id


  # Kubelet API
  ingress {
    from_port   = 10250
    to_port     = 10250
    protocol    = "tcp"
    self        = true
  }

  # NodePort Services
  ingress {
    from_port   = 30000
    to_port     = 32767
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Restrict in prod
  }

  # Calico BGP
  ingress {
    from_port   = 179
    to_port     = 179
    protocol    = "tcp"
    self        = true
  }

  # Calico VXLAN
  ingress {
    from_port   = 4789
    to_port     = 4789
    protocol    = "udp"
    self        = true
  }

  # Calico Typha
  ingress {
    from_port   = 5473
    to_port     = 5473
    protocol    = "tcp"
    self        = true
  }

  # Node Exporter (metrics)
  ingress {
    from_port   = 9100
    to_port     = 9100
    protocol    = "tcp"
    self        = true
  }

  # Kubelet Read-Only Port (deprecated, but sometimes used)
  ingress {
    from_port   = 10255
    to_port     = 10255
    protocol    = "tcp"
    self        = true
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cks-worker-nodes"
  }
}

resource "aws_security_group" "bastion" {
  name        = "cks-bastion"
  description = "Bastion host security group (SSM only)"
  vpc_id      = var.vpc_id

  // No ingress (no SSH)

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cks-bastion"
  }
}
