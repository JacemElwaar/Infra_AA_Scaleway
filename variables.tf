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
