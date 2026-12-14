variable "project" {
  description = "Nom du projet utilisé pour le nommage et la page web"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement (dev, staging, prod)"
  type        = string
}

variable "vpc_id" {
  description = "Identifiant du VPC dans lequel créer le Security Group"
  type        = string
}

variable "subnet_id" {
  description = "Identifiant du sous-réseau public où déployer l'instance EC2"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2 (ex. t3.micro, t3.small, t3.medium)"
  type        = string
}