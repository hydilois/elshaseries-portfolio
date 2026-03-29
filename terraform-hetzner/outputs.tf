output "server_ip" {
  description = "Adresse IPv4 publique du serveur — à utiliser dans Coolify comme Remote Server"
  value       = hcloud_server.nextjs.ipv4_address
}

output "server_ipv6" {
  description = "Adresse IPv6 du serveur"
  value       = hcloud_server.nextjs.ipv6_address
}

output "server_id" {
  description = "ID du serveur Hetzner"
  value       = hcloud_server.nextjs.id
}

output "server_status" {
  description = "Statut du serveur"
  value       = hcloud_server.nextjs.status
}

output "coolify_connect_command" {
  description = "Commande pour tester la connexion SSH (comme le fait Coolify)"
  value       = "ssh root@${hcloud_server.nextjs.ipv4_address}"
}