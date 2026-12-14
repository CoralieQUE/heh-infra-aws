output "instance_id" {
  description = "Identifiant de l'instance EC2 Nginx"
  value       = module.application.instance_id
}

output "public_ip" {
  description = "Adresse IP publique de l'instance EC2"
  value       = module.application.public_ip
}

output "public_dns" {
  description = "Nom DNS public de l'instance EC2"
  value       = module.application.public_dns
}

output "website_url" {
  description = "URL HTTP d'accès au serveur Nginx"
  value       = "http://${module.application.public_dns}"
}