output "control_plane_sg_id" {
  value = aws_security_group.control_plane.id
}

output "worker_nodes_sg_id" {
  value = aws_security_group.worker_nodes.id
}

output "bastion_sg_id" {
  value = aws_security_group.bastion.id
}
