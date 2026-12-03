# Terraform Remote Backend

Le projet utilise Amazon S3 comme backend distant pour stocker les fichiers Terraform State.

## Configuration

- Provider: AWS
- Region: us-east-1
- Storage: Amazon S3
- Encryption: AES256
- Versioning: Enabled
- State Locking: S3 Lockfile

## Environments

Chaque environnement possède une clé indépendante :

- dev/terraform.tfstate
- test/terraform.tfstate
- prod/terraform.tfstate

## Security

- Le bucket doit bloquer l'accès public.
- Le chiffrement doit être activé.
- Les accès IAM doivent respecter le principe du moindre privilège.
- Les credentials AWS ne doivent jamais être stockés dans Git.