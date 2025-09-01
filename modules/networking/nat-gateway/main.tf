// NAT Gateway module for CKS VPC
// - Allocates EIP
// - Creates NAT Gateway in public subnet

variable "public_subnet_id" {}
variable "az" {}

resource "aws_eip" "nat" {
  tags = { Name = "nat-eip-${var.az}" }
}

resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.nat.id
  subnet_id     = var.public_subnet_id
  tags = { Name = "nat-gw-${var.az}" }
}

output "nat_gateway_id" { value = aws_nat_gateway.this.id }
output "eip_id" { value = aws_eip.nat.id }
