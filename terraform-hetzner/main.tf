terraform {
  required_version = ">= 1.4"

  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.45"
    }
  }
}

# ─── Provider ────────────────────────────────────────────────────────────────

provider "hcloud" {
  token = var.hcloud_token
}

# ─── SSH Key (utilise la clé existante dans Hetzner) ─────────────────────────────────────────────────────────────────

data "hcloud_ssh_key" "default" {
  name = var.ssh_key_name
}

# ─── Firewall ────────────────────────────────────────────────────────────────

resource "hcloud_firewall" "web" {
  name = "web-firewall"

  # SSH
  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "22"
    source_ips = [
      "0.0.0.0/0",
      "::/0"
    ]
  }

  # HTTP
  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "80"
    source_ips = [
      "0.0.0.0/0",
      "::/0"
    ]
  }

  # HTTPS
  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "443"
    source_ips = [
      "0.0.0.0/0",
      "::/0"
    ]
  }
}

# ─── Server ──────────────────────────────────────────────────────────────────

resource "hcloud_server" "nextjs" {
  name        = var.server_name
  image       = "ubuntu-24.04"
  server_type = "cx22"
  location    = var.location

  ssh_keys = [
    data.hcloud_ssh_key.default.id
  ]

  firewall_ids = [
    hcloud_firewall.web.id
  ]

  labels = {
    environment = var.environment
    app         = "nextjs"
    managed_by  = "terraform"
  }

  # Script d'initialisation : installe Docker pour que Coolify puisse s'y connecter
  user_data = <<-EOF
    #!/bin/bash
    set -euo pipefail

    # Mise à jour système
    apt-get update && apt-get upgrade -y

    # Installation de Docker (requis par Coolify pour déployer)
    curl -fsSL https://get.docker.com | sh

    # Activation de Docker au démarrage
    systemctl enable docker
    systemctl start docker
  EOF
}