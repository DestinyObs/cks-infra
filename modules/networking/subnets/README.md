# Subnets Module

This module provisions public and private subnets across multiple AZs for a given VPC. It is designed for high availability and secure separation of workloads.

## Inputs
- `project`: Project name or alias
- `environment`: Environment name (dev, prod, etc.)
- `vpc_id`: The VPC ID to associate subnets with
- `public_subnet_cidrs`: List of CIDR blocks for public subnets
- `private_subnet_cidrs`: List of CIDR blocks for private subnets
- `public_azs`: List of AZs for public subnets
- `private_azs`: List of AZs for private subnets
- `tags`: Additional tags

## Outputs
- `public_subnet_ids`: IDs of the public subnets
- `private_subnet_ids`: IDs of the private subnets

## Usage Example
```hcl
module "subnets" {
  source               = "../../modules/networking/subnets"
  project              = var.project
  environment          = var.environment
  vpc_id               = module.vpc.vpc_id
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  public_azs           = var.public_azs
  private_azs          = var.private_azs
  tags                 = var.tags
}
```
