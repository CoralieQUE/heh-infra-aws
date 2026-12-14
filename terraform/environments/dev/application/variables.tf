variable "project" {
  description = "Nom du projet utilisé pour le nommage et la page web"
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

variable "instance_type" {
  description = "Type d'instance EC2 à déployer"
  type        = string
}

variable "state_bucket" {
  description = "Nom du bucket S3 contenant l'état distant du composant network"
  type        = string
}