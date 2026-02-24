variable "hcloud_token" {
    // Token API Hetzner Cloud (à créer dans la console Hetzner > Security > API Tokens)
  description = "Token API Hetzner Cloud (à créer dans la console Hetzner > Security > API Tokens)"
  type        = string
  sensitive   = true
}

variable "ssh_public_key" {
  description = "Clé SSH publique pour accéder au serveur (contenu du fichier ~/.ssh/id_ed25519.pub)"
  type        = string
}

variable "server_name" {
  description = "Nom du serveur"
  type        = string
  default     = "nextjs-app"
}

variable "location" {
  description = "Datacenter Hetzner (nbg1 = Nuremberg, fsn1 = Falkenstein, hel1 = Helsinki, ash = Ashburn)"
  type        = string
  default     = "nbg1"
}

variable "environment" {
  description = "Environnement (production, staging, development)"
  type        = string
  default     = "production"
}

variable "ssh_key_name" {
  description = "Nom de la clé SSH existante dans Hetzner (visible dans Security > SSH Keys)"
  type        = string
}