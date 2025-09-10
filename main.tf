module "game_env" {
  source = "./game-app"

  # -- General Configuration --
  environment_name      = "game-prod"
  container_registry_url = data.scaleway_registry_namespace.main.endpoint

  # -- Hostnames & Ingress --
  backend_hostname      = "game.archibelle.com"
  admin_frontend_hostname = "admin.game.archibelle.com"

  # -- Database Configuration --
  db_host     = data.scaleway_rdb_instance.main.load_balancer[0].ip
  db_port     = data.scaleway_rdb_instance.main.load_balancer[0].port
  db_name     = "archibelle_prod" # Or fetch from a data source if it exists
  db_user     = data.hcp_vault_secrets_app.game_secrets.secrets["DB_USER"]
  db_password = data.hcp_vault_secrets_app.game_secrets.secrets["DB_PASSWORD"]

  # -- Container Versions --
  container_tags = {
    backend        = "latest"
    admin_frontend = "latest"
  }
}
