module "game-prod" {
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
  db_name     = "archibelle_prod"
  db_user     = data.hcp_vault_secrets_app.game_secrets.secrets["DB_USER"]
  db_password = data.hcp_vault_secrets_app.game_secrets.secrets["DB_PASSWORD"]

  # -- Redis Configuration --
  redis_host = "your-prod-redis-host.scaleway.com" # Placeholder
  redis_port = 6379

  # -- Container Versions --
  container_tags = {
    backend        = "latest"
    admin_frontend = "latest"
  }
}

module "game-staging" {
  source = "./game-app"

  # -- General Configuration --
  environment_name      = "game-staging"
  container_registry_url = data.scaleway_registry_namespace.main.endpoint

  # -- Hostnames & Ingress --
  backend_hostname      = "staging.game.archibelle.com"
  admin_frontend_hostname = "staging.admin.game.archibelle.com"

  # -- Database Configuration --
  db_host     = data.scaleway_rdb_instance.main.load_balancer[0].ip # Note: This points to the same DB as prod. You'll likely want a separate staging DB.
  db_port     = data.scaleway_rdb_instance.main.load_balancer[0].port
  db_name     = "archibelle_staging"
  db_user     = data.hcp_vault_secrets_app.game_secrets.secrets["DB_USER"] # And same user/pass.
  db_password = data.hcp_vault_secrets_app.game_secrets.secrets["DB_PASSWORD"]

  # -- Redis Configuration --
  redis_host = "your-staging-redis-host.scaleway.com" # Placeholder
  redis_port = 6379

  # -- Container Versions --
  container_tags = {
    backend        = "develop"
    admin_frontend = "develop"
  }
}
