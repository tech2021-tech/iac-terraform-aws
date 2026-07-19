🇫🇷 **Français** · [🇬🇧 English](README.en.md)

# iac-terraform-aws — Infrastructure as Code (Terraform + AWS + Docker + CI)

Lab **anonymisé** illustrant un déploiement Cloud/DevOps de bout en bout :

- **IaC** : Terraform provisionne une instance AWS + security group
- **Conteneurs** : l'instance installe Docker (via user-data) et lance une application conteneurisée
- **CI** : GitHub Actions valide le code (`fmt`, `init`, `validate`) à chaque push

> ⚠️ Valeurs génériques (CIDR de documentation `203.0.113.0/24`, projet `demo-app`). Ne pas appliquer tel quel en production ; fournir vos propres variables et un backend d'état distant.

## Contenu

| Fichier | Rôle |
|---|---|
| `main.tf` | Provider AWS, security group, instance |
| `variables.tf` / `outputs.tf` | Paramètres et sorties |
| `user-data.sh` | Bootstrap Docker + conteneur |
| `.github/workflows/terraform.yml` | CI : fmt / init / validate |

## Démarrage

```bash
terraform init
terraform plan  -var="ami_id=ami-xxxxxxxx"
terraform apply -var="ami_id=ami-xxxxxxxx"
```

## Bonnes pratiques

- **Backend d'état distant** (S3 + verrou DynamoDB) en équipe.
- **Moindre privilège** IAM ; SSH restreint à un CIDR d'administration.
- **Immutabilité** : reconstruire plutôt que modifier à la main.
- S'étend vers **ECS / EKS** ou **Azure** (même logique IaC).
