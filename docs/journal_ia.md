# Journal d'usage de l'IA

| Date et étape | Outil IA et objectif du prompt | Ce que j'ai retenu | Ce que j'ai vérifié, modifié ou rejeté |
| :--- | :--- | :--- | :--- |
| 14 décembre 2026 — Étape 1 | Gemini : définir les règles du `.gitignore` et structurer le script d'amorçage des buckets S3 | Exclure `.terraform/`, les fichiers d'état (`*.tfstate`) et les identifiants tout en conservant les `.tfvars` ; les buckets d'état doivent exister avant le premier `terraform init` | J'ai relu les exclusions du `.gitignore`, puis vérifié et exécuté le script de création des buckets localement |