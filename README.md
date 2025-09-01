# Cybercloud Kubernetes Service (CKS) – Infrastructure as Code (IaC) Guide

## Overview
This repository provides a modular, production-grade Infrastructure as Code (IaC) foundation for the Cybercloud Kubernetes Service (CKS) platform. The goal is to enable secure, auditable, and repeatable provisioning of AWS infrastructure to support Kubernetes clusters for both test and production environments. All modules and workflows are designed for enterprise use, with a focus on automation, compliance, and operational excellence.

## Guiding Principles
- **Modularity:** Each infrastructure component is encapsulated in a reusable, parameterized module.
- **Security:** Least privilege, encryption in transit and at rest, and no hardcoded secrets. All access is via SSM Session Manager; no public SSH.
- **Compliance:** All resources are tagged, auditable, and provisioned through CI/CD pipelines. State is managed remotely with locking and backup.
- **Observability:** Logging, monitoring, and alerting are integrated from the start.
- **Cost Control:** Budgets, auto-shutdown, and tagging policies are enforced.
- **Documentation:** Every module and environment includes clear documentation, diagrams, and operational runbooks.

## Infrastructure Build Roadmap

### 1. Remote State & CI/CD Foundation
- S3 backend for Terraform state with encryption and versioning
- DynamoDB for state locking
- CI pipeline for lint, validate, plan, apply (manual approval)

### 2. Networking
- VPC with public/private subnets
- Route tables, NAT gateways, and internet gateway
- Security groups for control plane, nodes, and bastion

### 3. IAM & Access
- IAM roles and policies for nodes, SSM, and automation
- Instance profiles for EC2
- Key pair logic: auto-generate per environment and project alias, download locally, and manage securely

### 4. Compute
- EC2 modules for control plane and worker nodes
- Bastion host (SSM only, no public SSH)
- (Optional) Auto Scaling Group for workers

### 5. Storage
- EBS volumes for nodes (encrypted)
- (Optional) EFS for shared storage

### 6. Logging & Monitoring
- CloudWatch log groups and metric alarms
- Integration hooks for Prometheus/Grafana (K8s layer)

### 7. Cost Governance
- AWS Budgets and SNS alerts
- Auto-shutdown scheduler for non-prod

### 8. Tagging & Policy Enforcement
- Tagging policy module (env, owner, cost-center, etc.)
- Resource lifecycle policies

### 9. Bootstrap & Node Prep
- Cloud-init templates for node hardening, SSM registration, kubelet install, logging/metrics sidecars
- Ansible playbooks for post-bootstrap configuration

## Module Development Process
1. **Design:** Define module inputs/outputs, security/compliance requirements, and documentation.
2. **Implement:** Write Terraform/Ansible code, cloud-init templates, and tests.
3. **Document:** Update module README, diagrams, and usage examples.
4. **Review:** Peer review, CI validation, and security scan.
5. **Promote:** Merge to main after approval and CI pass.

## Keypair Management Logic
- For each environment, a unique SSH key pair is auto-generated using the project alias and environment name.
- The private key is securely downloaded to the operator’s local machine and never committed to source control.
- The public key is provisioned to the appropriate EC2 instances via Terraform.
- Key rotation and revocation procedures are documented in the runbook.

## Operational Runbooks
- Provisioning, scaling, upgrade, and teardown procedures
- Security hardening and incident response
- Backup and restore for state and critical data
- Inventory report generation (IPs, instance IDs, roles)

## Acceptance Criteria
- All resources are provisioned via CI/CD with no manual steps
- State is managed remotely and locked
- Nodes are reachable via SSM Session Manager
- All resources are tagged and cost controls are enforced
- Logging and monitoring are operational

## Next Steps
- Begin with the remote state and CI/CD foundation
- Progress module by module, following the roadmap above
- Update this README and module documentation as each phase is completed

---

For detailed module usage, see the `modules/` directory. For environment-specific configurations, see `environments/`. For operational procedures, see `runbooks/`.
