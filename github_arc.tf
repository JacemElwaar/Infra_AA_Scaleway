###############################################################################
# Create a dedicated namespace for ARC (optional, but recommended)
###############################################################################
resource "kubernetes_namespace" "arc_namespace_new" {
  metadata {
    name = "actions-runner-system"
  }
}

resource "kubernetes_namespace" "arc_namespace_runners" {
  metadata {
    name = "actions-runner-runners"
  }
}

###############################################################################
# Helm Release Resource
###############################################################################
resource "helm_release" "gha-runner-scale-set-controller" {
  name             = "gha-runner-scale-set-controller"
  repository       = "oci://ghcr.io/actions/actions-runner-controller-charts"
  chart            = "gha-runner-scale-set-controller"
  namespace        = kubernetes_namespace.arc_namespace_new.metadata[0].name
  create_namespace = false
  version          = var.arc_chart_version

  set {
    name  = "authSecret.create"
    value = "true"
  }

  set {
    name  = "authSecret.github_token"
    value = data.hcp_vault_secrets_app.github_secrets.secrets["GITHUB_PAT"]
  }

  wait = true
}

resource "helm_release" "gha_runner_scale_set" {
  name             = "arc-runner-set"
  namespace        = kubernetes_namespace.arc_namespace_runners.metadata[0].name
  create_namespace = false
  repository       = "oci://ghcr.io/actions/actions-runner-controller-charts"
  chart            = "gha-runner-scale-set"
  version          = var.arc_chart_version

  set {
    name  = "githubConfigUrl"
    value = data.hcp_vault_secrets_app.github_secrets.secrets["GITHUB_CONFIG_URL"]
  }
  set {
    name  = "githubConfigSecret.github_app_id"
    value = data.hcp_vault_secrets_app.github_secrets.secrets["GITHUB_APP_ID"]
  }
  set {
    name  = "githubConfigSecret.github_app_installation_id"
    value = data.hcp_vault_secrets_app.github_secrets.secrets["GITHUB_APP_INSTALLATION_ID"]
  }
  set {
    name  = "githubConfigSecret.github_app_private_key"
    value = base64decode(data.hcp_vault_secrets_app.github_secrets.secrets["GITHUB_APP_PRIVATE_KEY"])
  }

  wait = true
}
