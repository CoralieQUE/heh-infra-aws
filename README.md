# Projet AWS — Terraform et GitHub Actions

Automatisation du déploiement d'une infrastructure AWS multi-environnements (`dev`, `staging`, `prod`) dans la région `us-east-1` avec Terraform et GitHub Actions.

## Stockage distant du Terraform State (S3)

Les noms de buckets S3 étant uniques à l'échelle mondiale, les noms de base ont été adaptés de manière cohérente avec le suffixe `-cq` :

| Environnement | Bucket S3 d'état (`us-east-1`) |
| :--- | :--- |
| `dev` | `heh-tfstate-dev-cq` |
| `staging` | `heh-tfstate-staging-cq` |
| `prod` | `heh-tfstate-prod-cq` |

### Amorçage des buckets
Ces trois buckets sont créés une seule fois avant le premier `terraform init` via le script `scripts/create_bucket.sh`, qui active également le blocage de l'accès public, le versioning et le chiffrement par défaut (`AES256`).

## Suivi
- Journal d'usage de l'IA : `docs/journal_ia.md`