data "hcp_vault_secrets_app" "scaleway_creds" {
  app_name = var.vault_app_name_scaleway_creds
}

data "hcp_vault_secrets_app" "game_secrets" {
  app_name = var.vault_app_name_game_secrets
}

data "hcp_vault_secrets_app" "github_secrets" {
  app_name = var.vault_app_name_github_secrets
}

data "scaleway_k8s_cluster" "main" {
  cluster_id = var.SCW_K8S_CLUSTER_ID
  region     = var.SCW_K8S_CLUSTER_REGION
}

data "scaleway_rdb_instance" "main" {
  instance_id = var.SCW_RDB_INSTANCE_ID
  region      = var.SCW_K8S_CLUSTER_REGION # Assuming RDB is in the same region
}

data "scaleway_registry_namespace" "main" {
  namespace_id = var.SCW_CONTAINER_REGISTRY_ID
  region       = var.SCW_K8S_CLUSTER_REGION # Assuming registry is in the same region
}
