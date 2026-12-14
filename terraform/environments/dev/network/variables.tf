variable "project" {
  description = "Nom du projet utilisé comme préfixe des ressources"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement (dev, staging, prod)"
  type        = string
}

variable "region" {
  description = "Région AWS de déploiement"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage CIDR du VPC"
  type        = string
}

variable "single_nat_gateway" {
  description = "Utiliser une seule NAT Gateway partagée (true) ou une par zone de disponibilité (false)"
  type        = bool
}