variable "aws_region" {
  description = "Région AWS"
  type        = string
  default     = "eu-west-3"
}

variable "ssh_public_key" {
  description = "Clé SSH publique (contenu de ~/.ssh/id_ed25519.pub)"
  type        = string
}

variable "github_repo_url" {
  description = "URL du repo GitHub de l'app Next.js (ex: https://github.com/user/mon-app.git)"
  type        = string
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
  default     = "nextjs-app"
}

variable "instance_type" {
  description = "Type d'instance EC2 (t2.micro = free tier)"
  type        = string
  default     = "t3.micro"
}

variable "app_port" {
  description = "Port interne de l'app Next.js"
  type        = number
  default     = 3000
}

variable "domain_name" {
  description = "Nom de domaine (laisser vide si pas de domaine, l'app sera accessible via l'IP)"
  type        = string
  default     = ""
}

variable "environment" {
  description = "Environnement (production, staging, development)"
  type        = string
  default     = "production"
}
