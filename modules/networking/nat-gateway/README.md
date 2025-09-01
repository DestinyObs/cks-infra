# NAT Gateway Module

This module provisions an Elastic IP and a NAT Gateway in a specified public subnet for outbound internet access from private subnets.

## Inputs
- `public_subnet_id`: The public subnet ID for the NAT Gateway
- `az`: The Availability Zone (for naming)

## Outputs
- `nat_gateway_id`: The NAT Gateway ID
- `eip_id`: The Elastic IP ID

## Example Usage
```hcl
module "nat_gateway_az1" {
  source           = "../modules/networking/nat-gateway"
  public_subnet_id = module.subnets.public_subnet_ids[0]
  az               = var.azs[0]
}
```
