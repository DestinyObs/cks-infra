module "cloudwatch" {
  source        = "../../modules/monitoring/cloudwatch"
  environment   = var.environment
  tags          = var.tags
  instance_ids  = [
    module.control_plane.instance_id,
    module.worker_node_1.instance_id,
    module.worker_node_2.instance_id,
    module.bastion.bastion_instance_id
  ]
}
// Dev environment configuration for custom VPC networking

module "vpc" {
  source          = "../../modules/networking/vpc"
  project         = var.project
  environment     = var.environment
  vpc_cidr        = var.vpc_cidr
  instance_tenancy = var.instance_tenancy
  tags            = var.tags
}

module "subnets" {
  source                = "../../modules/networking/subnets"
  project               = var.project
  environment           = var.environment
  vpc_id                = module.vpc.vpc_id
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
  public_azs            = var.public_azs
  private_azs           = var.private_azs
  tags                  = var.tags
}
// Internet Gateway is created in the VPC module and output as module.vpc.igw_id

module "route_tables" {
  source             = "../../modules/networking/route-tables"
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.subnets.public_subnet_ids
  private_subnet_ids = module.subnets.private_subnet_ids
  igw_id             = module.vpc.igw_id
}

// NAT Gateway for each AZ (example for 2 AZs)
module "nat_gateway_az1" {
  source           = "../../modules/networking/nat-gateway"
  public_subnet_id = module.subnets.public_subnet_ids[0]
  az               = var.public_azs[0]
}
module "nat_gateway_az2" {
  source           = "../../modules/networking/nat-gateway"
  public_subnet_id = module.subnets.public_subnet_ids[1]
  az               = var.public_azs[1]
}

module "security_groups" {
  source = "../../modules/networking/security-groups"
  vpc_id = module.vpc.vpc_id
}

module "iam_roles" {
  source         = "../../modules/iam/roles"
  project        = var.project
  environment    = var.environment
  ssm_policy_arn = module.iam_policies.ssm_policy_arn
  cloudwatch_monitoring_policy_arn = module.iam_policies.cloudwatch_monitoring_policy_arn
}

module "iam_policies" {
  source = "../../modules/iam/policies"
}

module "instance_profiles" {
  source                  = "../../modules/iam/instance-profiles"
  control_plane_role_name = module.iam_roles.control_plane_role_arn
  worker_node_role_name   = module.iam_roles.worker_node_role_arn
  ssm_role_name           = module.iam_roles.ssm_role_arn
}

module "keypair" {
  source      = "../../modules/iam/keypair"
  project     = var.project
  environment = var.environment
}

// Fetch latest Ubuntu 22.04 LTS AMI (HVM, EBS, x86_64)
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

// Control plane EC2 instance
module "control_plane" {
  source                = "../../modules/compute/ec2"
  ami_id                = data.aws_ami.ubuntu.id
  instance_type         = var.control_plane_instance_type
  subnet_id             = module.subnets.public_subnet_ids[0]
  security_group_ids    = [module.security_groups.control_plane_sg_id]
  iam_instance_profile  = module.instance_profiles.control_plane_instance_profile_arn
  key_name              = module.keypair.key_name
  tags                  = merge(var.tags, { Name = "cks-control-plane" })
}

// Worker node EC2 instance (example for 2 nodes)
module "worker_node_1" {
  source                = "../../modules/compute/ec2"
  ami_id                = data.aws_ami.ubuntu.id
  instance_type         = var.worker_node_instance_type
  subnet_id             = module.subnets.private_subnet_ids[0]
  security_group_ids    = [module.security_groups.worker_nodes_sg_id]
  iam_instance_profile  = module.instance_profiles.worker_node_instance_profile_arn
  key_name              = module.keypair.key_name
  tags                  = merge(var.tags, { Name = "cks-worker-node-1" })
}
module "worker_node_2" {
  source                = "../../modules/compute/ec2"
  ami_id                = data.aws_ami.ubuntu.id
  instance_type         = var.worker_node_instance_type
  subnet_id             = module.subnets.private_subnet_ids[1]
  security_group_ids    = [module.security_groups.worker_nodes_sg_id]
  iam_instance_profile  = module.instance_profiles.worker_node_instance_profile_arn
  key_name              = module.keypair.key_name
  tags                  = merge(var.tags, { Name = "cks-worker-node-2" })
}

// Bastion host (SSM only)
module "bastion" {
  source                = "../../modules/compute/bastion"
  ami_id                = data.aws_ami.ubuntu.id
  instance_type         = var.bastion_instance_type
  subnet_id             = module.subnets.public_subnet_ids[0]
  security_group_id     = module.security_groups.bastion_sg_id
  iam_instance_profile  = module.instance_profiles.ssm_instance_profile_arn
  tags                  = merge(var.tags, { Name = "cks-bastion" })
}

module "budget" {
  source        = "../../modules/cost/budget"
  environment   = var.environment
  monthly_limit = "100" # USD
  start_date    = "2025-08-01"
  alert_emails  = ["destinyobueh@gmail.com"]
}



module "efs" {
  source              = "../../modules/storage/efs"
  project             = var.project
  environment         = var.environment
  tags                = var.tags
  subnet_ids          = module.subnets.private_subnet_ids
  security_group_id   = module.security_groups.worker_nodes_sg_id
}