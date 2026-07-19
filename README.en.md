[🇫🇷 Français](README.md) · 🇬🇧 **English**

# iac-terraform-aws — Infrastructure as Code (Terraform + AWS + Docker + CI)

An **anonymized** lab showing an end-to-end Cloud/DevOps deployment:

- **IaC**: Terraform provisions an AWS instance + security group
- **Containers**: the instance installs Docker (via user-data) and runs a containerized app
- **CI**: GitHub Actions validates the code (`fmt`, `init`, `validate`) on every push

> ⚠️ Generic values (documentation CIDR `203.0.113.0/24`, project `demo-app`). Do not apply as-is in production; provide your own variables and a remote state backend.

## Contents

| File | Role |
|---|---|
| `main.tf` | AWS provider, security group, instance |
| `variables.tf` / `outputs.tf` | Inputs and outputs |
| `user-data.sh` | Docker + container bootstrap |
| `.github/workflows/terraform.yml` | CI: fmt / init / validate |

## Getting started

```bash
terraform init
terraform plan  -var="ami_id=ami-xxxxxxxx"
terraform apply -var="ami_id=ami-xxxxxxxx"
```

## Best practices

- **Remote state backend** (S3 + DynamoDB lock) for teams.
- **Least-privilege** IAM; SSH restricted to an admin CIDR.
- **Immutability**: rebuild rather than hand-edit.
- Extends to **ECS / EKS** or **Azure** (same IaC logic).
