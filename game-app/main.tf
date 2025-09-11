# Create a dedicated namespace for the environment
resource "kubernetes_namespace" "main" {
  metadata {
    name = var.environment_name
  }
}

# --- Backend Deployment ---
resource "kubernetes_deployment" "backend" {
  metadata {
    name      = "game-backend"
    namespace = kubernetes_namespace.main.metadata.0.name
  }
  spec {
    replicas = 1
    selector {
      match_labels = {
        app = "GameBackend"
      }
    }
    template {
      metadata {
        labels = {
          app = "GameBackend"
        }
      }
      spec {
        container {
          name              = "game-backend"
          image             = "${var.container_registry_url}/game-backend:${var.container_tags["backend"]}"
          image_pull_policy = "Always"

          port {
            container_port = 8000
          }

          env {
            name  = "DB_HOST"
            value = var.db_host
          }
          env {
            name  = "DB_PORT"
            value = var.db_port
          }
          env {
            name  = "DB_NAME"
            value = var.db_name
          }
          env {
            name  = "DB_USER"
            value = var.db_user
          }
          env {
            name  = "DB_PASSWORD"
            value = var.db_password
          }
          env {
            name  = "DJANGO_SETTINGS_MODULE"
            value = "archibelle_backend.settings" # Assuming this is your settings module
          }
          env {
            name  = "REDIS_HOST"
            value = var.redis_host
          }
          env {
            name  = "REDIS_PORT"
            value = var.redis_port
          }
        }
      }
    }
  }
}

# --- Admin Frontend Deployment ---
resource "kubernetes_deployment" "admin_frontend" {
  metadata {
    name      = "game-admin-frontend"
    namespace = kubernetes_namespace.main.metadata.0.name
  }
  spec {
    replicas = 1
    selector {
      match_labels = {
        app = "GameAdminFrontend"
      }
    }
    template {
      metadata {
        labels = {
          app = "GameAdminFrontend"
        }
      }
      spec {
        container {
          name              = "game-admin-frontend"
          image             = "${var.container_registry_url}/game-admin-frontend:${var.container_tags["admin_frontend"]}"
          image_pull_policy = "Always"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}

# --- Backend Service ---
resource "kubernetes_service" "backend" {
  metadata {
    name      = "game-backend-service"
    namespace = kubernetes_namespace.main.metadata.0.name
  }
  spec {
    selector = {
      app = kubernetes_deployment.backend.spec.0.template.0.metadata.0.labels.app
    }
    port {
      port        = 80
      target_port = 8000
    }
  }
}

# --- Admin Frontend Service ---
resource "kubernetes_service" "admin_frontend" {
  metadata {
    name      = "game-admin-frontend-service"
    namespace = kubernetes_namespace.main.metadata.0.name
  }
  spec {
    selector = {
      app = kubernetes_deployment.admin_frontend.spec.0.template.0.metadata.0.labels.app
    }
    port {
      port        = 80
      target_port = 80
    }
  }
}

# --- Ingress to expose services ---
resource "kubernetes_ingress_v1" "main" {
  metadata {
    name      = "game-ingress"
    namespace = kubernetes_namespace.main.metadata.0.name
    annotations = {
      "cert-manager.io/cluster-issuer" = "letsencrypt-prod" # Assumes a cert-manager ClusterIssuer named 'letsencrypt-prod'
    }
  }
  spec {
    ingress_class_name = "nginx"

    # TLS for the backend
    tls {
      hosts       = [var.backend_hostname]
      secret_name = "${var.backend_hostname}-tls"
    }

    # TLS for the admin frontend
    tls {
      hosts       = [var.admin_frontend_hostname]
      secret_name = "${var.admin_frontend_hostname}-tls"
    }

    # Routing rules
    rule {
      host = var.backend_hostname
      http {
        path {
          path_type = "Prefix"
          path      = "/"
          backend {
            service {
              name = kubernetes_service.backend.metadata.0.name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
    rule {
      host = var.admin_frontend_hostname
      http {
        path {
          path_type = "Prefix"
          path      = "/"
          backend {
            service {
              name = kubernetes_service.admin_frontend.metadata.0.name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}
