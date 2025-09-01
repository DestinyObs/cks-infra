resource "aws_cloudwatch_metric_alarm" "memory_high" {
  count                = length(var.instance_ids)
  alarm_name           = "${var.environment}-${local.node_names[count.index]}-memory-high"
  comparison_operator  = "GreaterThanThreshold"
  evaluation_periods   = 2
  metric_name          = "mem_used_percent"
  namespace            = "CWAgent"
  period               = 300
  statistic            = "Average"
  threshold            = 80
  alarm_description    = "Memory usage exceeds 80% (CloudWatch agent required)"
  actions_enabled      = false
  dimensions = {
    InstanceId = var.instance_ids[count.index]
  }
}

resource "aws_cloudwatch_metric_alarm" "network_in_high" {
  count                = length(var.instance_ids)
  alarm_name           = "${var.environment}-${local.node_names[count.index]}-network-in-high"
  comparison_operator  = "GreaterThanThreshold"
  evaluation_periods   = 2
  metric_name          = "NetworkIn"
  namespace            = "AWS/EC2"
  period               = 300
  statistic            = "Average"
  threshold            = 104857600 # 100MB in 5min
  alarm_description    = "Network in exceeds 100MB/5min"
  actions_enabled      = false
  dimensions = {
    InstanceId = var.instance_ids[count.index]
  }
}

resource "aws_cloudwatch_metric_alarm" "network_out_high" {
  count                = length(var.instance_ids)
  alarm_name           = "${var.environment}-${local.node_names[count.index]}-network-out-high"
  comparison_operator  = "GreaterThanThreshold"
  evaluation_periods   = 2
  metric_name          = "NetworkOut"
  namespace            = "AWS/EC2"
  period               = 300
  statistic            = "Average"
  threshold            = 104857600 # 100MB in 5min
  alarm_description    = "Network out exceeds 100MB/5min"
  actions_enabled      = false
  dimensions = {
    InstanceId = var.instance_ids[count.index]
  }
}

# Example: Custom metric/alert logic (user can add more via variables or module expansion)
# To add more custom alarms, expand this module with additional variables and resource blocks as needed.
// CloudWatch Logging & Monitoring for CKS

resource "aws_cloudwatch_log_group" "k8s" {
  name              = "/cks/${var.environment}/k8s"
  retention_in_days = 30
  tags              = var.tags
}

resource "aws_cloudwatch_log_group" "system" {
  name              = "/cks/${var.environment}/system"
  retention_in_days = 30
  tags              = var.tags
}

locals {
  node_names = length(var.instance_ids) == 4 ? ["control-plane", "worker-1", "worker-2", "bastion"] : [for i in range(length(var.instance_ids)) : "node-${i+1}"]
}

resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  count                = length(var.instance_ids)
  alarm_name           = "${var.environment}-${local.node_names[count.index]}-cpu-high"
  comparison_operator  = "GreaterThanThreshold"
  evaluation_periods   = 2
  metric_name          = "CPUUtilization"
  namespace            = "AWS/EC2"
  period               = 300
  statistic            = "Average"
  threshold            = 80
  alarm_description    = "CPU usage exceeds 80%"
  actions_enabled      = false
  dimensions = {
    InstanceId = var.instance_ids[count.index]
  }
}

resource "aws_cloudwatch_metric_alarm" "disk_low" {
  count                = length(var.instance_ids)
  alarm_name           = "${var.environment}-${local.node_names[count.index]}-disk-low"
  comparison_operator  = "LessThanThreshold"
  evaluation_periods   = 2
  metric_name          = "FreeStorageSpace"
  namespace            = "AWS/EC2"
  period               = 300
  statistic            = "Average"
  threshold            = 10737418240 # 10GB
  alarm_description    = "Disk free space below 10GB"
  actions_enabled      = false
  dimensions = {
    InstanceId = var.instance_ids[count.index]
  }
}
