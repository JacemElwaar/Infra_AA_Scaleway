variable "HCP_CLIENT_ID" {
  type        = string
  description = "The HCP client ID."
}

variable "HCP_CLIENT_SECRET" {
  type        = string
  description = "The HCP client secret."
  sensitive   = true
}

variable "HCP_PROJECT_ID" {
  type        = string
  description = "The HCP project ID."
}

variable "SCW_PROJECT_ID" {
  type        = string
  description = "The Scaleway project ID."
}

variable "SCW_ORGANIZATION_ID" {
  type        = string
  description = "The Scaleway organization ID."
}

variable "SCW_K8S_CLUSTER_ID" {
  type        = string
  description = "The ID of the Scaleway Kubernetes cluster."
}

variable "SCW_K8S_CLUSTER_REGION" {
  type        = string
  description = "The region of the Scaleway Kubernetes cluster."
}

variable "SCW_RDB_INSTANCE_ID" {
  type        = string
  description = "The ID of the Scaleway RDB instance."
}

variable "SCW_CONTAINER_REGISTRY_ID" {
  type        = string
  description = "The ID of the Scaleway container registry."
}

variable "vault_app_name_scaleway_creds" {
  type        = string
  description = "The name of the HCP Vault application for Scaleway credentials."
}

variable "vault_app_name_game_secrets" {
  type        = string
  description = "The name of the HCP Vault application for game secrets."
}

variable "arc_chart_version" {
  type        = string
  description = "Version of the ARC Helm charts"
  default     = "0.10.1"
}

variable "vault_app_name_github_secrets" {
  type        = string
  description = "The name of the HCP Vault application for GitHub secrets."
}
