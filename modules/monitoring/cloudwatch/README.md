# CloudWatch Logging & Monitoring Module

This module provisions CloudWatch log groups for Kubernetes and system logs, and sets up metric alarms for EC2 nodes.

## Resources
- CloudWatch log group for K8s
- CloudWatch log group for system logs
- Metric alarms for CPU and disk

## Inputs
- `environment`: Environment name (e.g., dev, prod)
- `tags`: Tags to apply to resources
- `instance_id`: EC2 Instance ID for alarms

## Outputs
- `k8s_log_group_arn`: ARN of the K8s log group
- `system_log_group_arn`: ARN of the system log group

## Usage Example
```hcl
module "cloudwatch" {
  source      = "../../modules/monitoring/cloudwatch"
  environment = var.environment
  tags        = var.tags
  instance_id = aws_instance.control_plane.id
}
```
