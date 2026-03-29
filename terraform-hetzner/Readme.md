# Hetzner Infrastructure — Terraform

Infrastructure as Code pour déployer un serveur Next.js sur Hetzner Cloud, managé par Coolify.

## Architecture

```
┌─────────────────────┐         SSH          ┌─────────────────────┐
│   coolify-server    │ ──────────────────▶  │    nextjs-app       │
│   (CAX11 - ARM)     │    déploiements      │    (CX22 - x86)     │
│   Coolify UI        │                      │    Docker + App      │
└─────────────────────┘                      └─────────────────────┘
     existant                                  créé par Terraform
```

## Prérequis

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- Un [token API Hetzner](https://console.hetzner.cloud/) (Security > API Tokens > Generate)
- Une clé SSH (générer avec `ssh-keygen -t ed25519` si besoin)

## Démarrage rapide

```bash
# 1. Copier et remplir les variables
cp terraform.tfvars.example terraform.tfvars
# → Édite terraform.tfvars avec ton token et ta clé SSH

# 2. Initialiser Terraform
terraform init

# 3. Vérifier ce qui va être créé
terraform plan

# 4. Créer l'infrastructure
terraform apply

# 5. Récupérer l'IP du serveur
terraform output server_ip
```

## Connecter le serveur à Coolify

1. Récupère l'IP avec `terraform output server_ip`
2. Dans Coolify → **Servers** → **Add Server**
3. Entre l'IP, port SSH 22, user `root`
4. Coolify va installer son agent automatiquement
5. Tu peux ensuite déployer ton app Next.js dessus

## Fichiers

| Fichier | Description |
|---------|-------------|
| `main.tf` | Ressources : serveur, firewall, clé SSH |
| `variables.tf` | Variables d'entrée |
| `outputs.tf` | Valeurs de sortie (IP, etc.) |
| `terraform.tfvars.example` | Template des variables |

## Commandes utiles

```bash
terraform plan          # Voir les changements prévus
terraform apply         # Appliquer les changements
terraform destroy       # Supprimer toute l'infrastructure
terraform output        # Voir les outputs (IP, etc.)
terraform state list    # Lister les ressources gérées
```