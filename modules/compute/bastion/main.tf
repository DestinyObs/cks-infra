// Bastion host module for CKS (SSM only, no public SSH)


resource "aws_instance" "bastion" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  iam_instance_profile   = var.iam_instance_profile
  associate_public_ip_address = true
  key_name               = var.key_name
  tags                   = var.tags
  root_block_device {
    volume_size = 10
    volume_type = "gp3"
    delete_on_termination = true
    encrypted = true
  }
}

