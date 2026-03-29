# Terraform AWS — Next.js Deployment

Déploiement automatique d'une app Next.js sur AWS EC2 (free tier) avec Docker et Nginx.

## Architecture

```
            Internet
               │
               ▼
    ┌─────────────────────┐
    │   EC2 t2.micro      │
    │   (eu-west-3/Paris) │
    │                     │
    │  ┌───────────────┐  │
    │  │    Nginx       │  │  ← port 80/443 (reverse proxy)
    │  │  (+ Certbot)   │  │
    │  └───────┬───────┘  │
    │          │          │
    │  ┌───────▼───────┐  │
    │  │   Docker       │  │  ← port 3000 (interne)
    │  │   Next.js App  │  │
    │  └───────────────┘  │
    └─────────────────────┘
```

## Ce qui est créé par Terraform

- **EC2 t2.micro** : instance Ubuntu 24.04 (free tier)
- **Security Group** : SSH (22) + HTTP (80) + HTTPS (443)
- **Key Pair** : ta clé SSH pour l'accès
- **Elastic IP** : IP fixe gratuite (tant qu'attachée)

## Ce qui est installé automatiquement

- Docker + Docker Compose
- Nginx (reverse proxy)
- Ton app Next.js (clonée, buildée, lancée)
- Certbot + SSL (si tu as un domaine)
- Script `redeploy.sh` pour les mises à jour

## Prérequis

1. [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.4
2. [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) configuré
3. Une clé SSH : `ssh-keygen -t ed25519`
4. Un repo GitHub avec ton app Next.js

### Configurer AWS CLI

```bash
aws configure
# → Access Key ID     : (depuis AWS Console > IAM > Security Credentials)
# → Secret Access Key : ...
# → Region            : eu-west-3
# → Output format     : json
```

## Démarrage rapide

```bash
# 1. Copier et remplir les variables
cp terraform.tfvars.example terraform.tfvars
# → Éditer avec ta clé SSH et l'URL de ton repo GitHub

# 2. Initialiser
terraform init

# 3. Vérifier
terraform plan

# 4. Déployer
terraform apply

# 5. Attendre ~3-5 minutes que l'init se termine, puis :
terraform output app_url
```

## Important : next.config.js

Pour que le Dockerfile fonctionne, assure-toi que ton `next.config.js` contient :

```js
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'standalone',
}

module.exports = nextConfig
```

Le mode `standalone` permet à Next.js de créer un serveur autonome dans le build Docker.

## Mettre à jour l'app

Après un `git push` sur ton repo, connecte-toi au serveur et lance le script :

```bash
ssh ubuntu@<IP>
./redeploy.sh
```

## Commandes utiles

```bash
# Terraform
terraform output           # Voir l'IP et l'URL
terraform destroy          # Tout supprimer

# Sur le serveur (après SSH)
docker logs nextjs-app     # Logs de l'app
docker ps                  # Voir les containers
./redeploy.sh              # Mettre à jour l'app
sudo tail -f /var/log/init-script.log  # Logs d'initialisation
```

## Coûts

Sur le free tier : **0€/mois** (EC2 t2.micro + 30 Go + Elastic IP).
Après expiration du free tier : ~8-10€/mois.

## Structure

```
terraform-aws/
├── main.tf                    # Ressources AWS
├── variables.tf               # Variables d'entrée
├── outputs.tf                 # Sorties (IP, URL)
├── terraform.tfvars.example   # Template des variables
├── .gitignore
├── scripts/
│   └── init.sh                # Script d'initialisation du serveur
└── README.md
```
