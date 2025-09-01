# Security Groups Module

This module provisions security groups for the Kubernetes control plane, worker nodes, and bastion host.

## Inputs
- `vpc_id`: The VPC ID to associate security groups with.

## Outputs
- `control_plane_sg_id`: Security group ID for the control plane
- `worker_nodes_sg_id`: Security group ID for worker nodes
- `bastion_sg_id`: Security group ID for the bastion host

## Example Usage
```hcl
module "security_groups" {
  source = "../../modules/networking/security-groups"
  vpc_id = module.vpc.vpc_id
}
```

> **Note:** Adjust ingress rules for production to restrict access to trusted IPs or networks.
