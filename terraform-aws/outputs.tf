output "app_url" {
  description = "URL de l'application"
  value       = var.domain_name != "" ? "https://${var.domain_name}" : "http://${aws_eip.app.public_ip}"
}

output "server_ip" {
  description = "IP publique du serveur"
  value       = aws_eip.app.public_ip
}

output "ssh_command" {
  description = "Commande SSH pour se connecter"
  value       = "ssh ubuntu@${aws_eip.app.public_ip}"
}

output "instance_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.app.id
}
