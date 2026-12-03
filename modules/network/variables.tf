variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement (dev, test, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage d'adresses IP du VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR des sous-reseaux publics"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR des sous-reseaux privés"
  type        = list(string)
}