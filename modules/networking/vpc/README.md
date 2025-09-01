# VPC Module

This module provisions a production-grade, fully parameterized VPC for the Kubernetes platform.

## Inputs
| Name             | Description                                         | Type        | Default         |
|------------------|-----------------------------------------------------|-------------|-----------------|
| project          | Project name or alias                               | string      | n/a             |
| environment      | Environment name (dev, prod, etc.)                  | string      | n/a             |
| vpc_cidr         | CIDR block for the VPC                              | string      | 10.0.0.0/16     |
| instance_tenancy | The allowed tenancy of instances in the VPC         | string      | default         |
| tags             | Additional tags to apply to all resources           | map(string) | {}              |

## Outputs
| Name           | Description                |
|----------------|----------------------------|
| vpc_id         | The ID of the VPC          |
| vpc_cidr_block | The CIDR block of the VPC  |

## Usage Example
```hcl
module "vpc" {
  source          = "../../modules/networking/vpc"
  project         = var.project
  environment     = var.environment
  vpc_cidr        = var.vpc_cidr
  instance_tenancy = var.instance_tenancy
  tags            = var.tags
}
```
