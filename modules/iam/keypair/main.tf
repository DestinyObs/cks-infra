// Key pair module for CKS (auto-generate per env/project, download private key locally)


resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "this" {
  key_name   = "${var.project}-${var.environment}-key"
  public_key = tls_private_key.this.public_key_openssh
}

resource "local_file" "private_key" {
  content              = tls_private_key.this.private_key_pem
  filename             = "${path.module}/../../generated-keys/${var.project}-${var.environment}-id_rsa"
  file_permission      = "0600"
  directory_permission = "0700"
}

