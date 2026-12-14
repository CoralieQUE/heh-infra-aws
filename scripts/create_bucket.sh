#!/usr/bin/env bash
set -euo pipefail

REGION="us-east-1"
BUCKETS=(
  "heh-tfstate-dev-cq"
  "heh-tfstate-staging-cq"
  "heh-tfstate-prod-cq"
)

for BUCKET in "${BUCKETS[@]}"; do
  if aws s3api head-bucket --bucket "${BUCKET}" >/dev/null 2>&1; then
    echo "Le bucket ${BUCKET} existe déjà, application de la sécurisation..."
  else
    echo "Création du bucket S3 : ${BUCKET} (région ${REGION})..."
    aws s3api create-bucket \
      --bucket "${BUCKET}" \
      --region "${REGION}"
  fi

  echo "  -> Blocage de l'accès public sur ${BUCKET}..."
  aws s3api put-public-access-block \
    --bucket "${BUCKET}" \
    --public-access-block-configuration \
    "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

  echo "  -> Activation du versioning sur ${BUCKET}..."
  aws s3api put-bucket-versioning \
    --bucket "${BUCKET}" \
    --versioning-configuration Status=Enabled

  echo "  -> Activation du chiffrement par défaut (AES256) sur ${BUCKET}..."
  aws s3api put-bucket-encryption \
    --bucket "${BUCKET}" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
done

echo "Les 3 buckets S3 sont créés et sécurisés avec succès."