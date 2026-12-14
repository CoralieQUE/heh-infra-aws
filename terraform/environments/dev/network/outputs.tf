output "vpc_id" {
  description = "Identifiant du VPC créé"
  value       = module.vpc.vpc_id
}

output "public_subnets" {
  description = "Liste des identifiants des sous-réseaux publics"
  value       = module.vpc.public_subnets
}

output "private_subnets" {
  description = "Liste des identifiants des sous-réseaux privés"
  value       = module.vpc.private_subnets
}