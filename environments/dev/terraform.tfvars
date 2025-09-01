public_subnet_cidrs = ["10.10.1.0/24", "10.10.2.0/24"]
private_subnet_cidrs = ["10.10.101.0/24", "10.10.102.0/24"]
public_azs = ["us-east-2a", "us-east-2b"]
private_azs = ["us-east-2a", "us-east-2b"]
project = "cks-infra"
environment = "dev"
vpc_cidr = "10.10.0.0/16"
instance_tenancy = "default"
tags = {
	Owner   = "networking-team"
	Purpose = "kaas-dev"
}
aws_region = "us-east-2"
