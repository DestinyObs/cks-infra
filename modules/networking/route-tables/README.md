# Route Tables Module

This module creates public and private route tables, associates them with the appropriate subnets, and attaches the Internet Gateway (IGW) to the public route table.

## Inputs
- `vpc_id`: The VPC ID
- `public_subnet_ids`: List of public subnet IDs
- `private_subnet_ids`: List of private subnet IDs
- `igw_id`: The Internet Gateway ID

## Outputs
- `public_route_table_id`: The ID of the public route table
- `private_route_table_id`: The ID of the private route table

## Example Usage
```hcl
module "route_tables" {
  source            = "../modules/networking/route-tables"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.subnets.public_subnet_ids
  private_subnet_ids = module.subnets.private_subnet_ids
  igw_id            = aws_internet_gateway.this.id
}
```
