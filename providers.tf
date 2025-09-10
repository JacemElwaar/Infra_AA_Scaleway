terraform {
  required_providers {
    scaleway = {
      source  = "scaleway/scaleway"
      version = "~> 2.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0.0"
    }
    hcp = {
      source  = "hashicorp/hcp"
      version = "~> 0.75"
    }
  }
}

provider "hcp" {
  client_id     = var.HCP_CLIENT_ID
  client_secret = var.HCP_CLIENT_SECRET
  project_id    = var.HCP_PROJECT_ID
}

provider "scaleway" {
  access_key = data.hcp_vault_secrets_app.scaleway_creds.secrets["SCW_ACCESS_KEY"]
  secret_key = data.hcp_vault_secrets_app.scaleway_creds.secrets["SCW_SECRET_KEY"]
  project_id = var.SCW_PROJECT_ID
}

provider "kubernetes" {
  cluster_ca_certificate = base64decode(data.scaleway_k8s_cluster.main.kubeconfig[0].cluster_ca_certificate)
  token                  = data.scaleway_k8s_cluster.main.kubeconfig[0].token
  host                   = data.scaleway_k8s_cluster.main.kubeconfig[0].host
}
