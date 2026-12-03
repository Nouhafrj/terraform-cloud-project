
# Terraform Cloud Infrastructure with CI/CD

## 1. Présentation

Ce projet consiste à automatiser le déploiement d'une infrastructure Cloud AWS avec Terraform et GitHub Actions.

## 2. Architecture AWS

L'infrastructure comprend :

- VPC avec deux Availability Zones
- Deux sous-réseaux publics
- Deux sous-réseaux privés
- Internet Gateway
- NAT Gateway
- Application Load Balancer
- EC2 Launch Template
- Auto Scaling Group
- RDS MySQL
- S3 Bucket
- Security Groups

## 3. Technologies utilisées

- AWS
- Terraform
- Git
- GitHub Actions
- Amazon VPC
- Amazon EC2
- Amazon RDS
- Amazon S3

## 4. Structure du projet

- modules/network : réseau AWS
- modules/security : groupes de sécurité
- modules/load-balancer : équilibrage de charge
- modules/compute : instances EC2 et Auto Scaling
- modules/database : base de données MySQL
- modules/storage : stockage S3
- environments : configurations dev, test et prod
- .github/workflows : pipeline CI/CD
- docs : documentation technique

## 5. Sécurité

- RDS n'est pas accessible publiquement.
- Le trafic MySQL est autorisé uniquement depuis le groupe de sécurité applicatif.
- Le bucket S3 bloque l'accès public.
- Le chiffrement S3 est activé.
- Les mots de passe ne sont pas stockés dans Git.

## 6. CI/CD

GitHub Actions effectue automatiquement :

1. Terraform Format
2. Terraform Init
3. Terraform Validate

## 7. Backend Terraform

Un backend S3 distant est prévu avec chiffrement et verrouillage d'état.

Il nécessite la création préalable du bucket backend.

## 8. Environnements

Le projet prévoit trois environnements :

- Development
- Test
- Production

## 9. Validation

Commandes utilisées :

```powershell
terraform fmt -recursive
terraform init
terraform validate
terraform plan
```

## 10. Déploiement

Le déploiement AWS reste à effectuer après configuration du backend, vérification des paramètres et validation des coûts.
