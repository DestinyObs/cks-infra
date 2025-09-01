// EFS module for K8s shared storage

resource "aws_efs_file_system" "this" {
  creation_token = "${var.project}-${var.environment}-efs"
  encrypted      = true
  tags = merge(var.tags, {
    Name = "${var.project}-${var.environment}-efs"
  })
}

resource "aws_efs_mount_target" "this" {
  count          = length(var.subnet_ids)
  file_system_id = aws_efs_file_system.this.id
  subnet_id      = var.subnet_ids[count.index]
  security_groups = [var.security_group_id]
}
