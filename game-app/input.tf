variable "environment_name" {
  type        = string
  description = "The name of the environment (e.g., 'game-prod')."
}

variable "container_registry_url" {
  type        = string
  description = "The URL of the Scaleway container registry."
}

variable "backend_hostname" {
  type        = string
  description = "The hostname for the game backend."
}

variable "admin_frontend_hostname" {
  type        = string
  description = "The hostname for the admin frontend."
}

variable "db_host" {
  type        = string
  description = "The database host."
}

variable "db_port" {
  type        = number
  description = "The database port."
}

variable "db_name" {
  type        = string
  description = "The database name."
}

variable "db_user" {
  type        = string
  description = "The database user."
}

variable "db_password" {
  type        = string
  description = "The database password."
  sensitive   = true
}

variable "redis_host" {
  type        = string
  description = "The Redis host."
}

variable "redis_port" {
  type        = number
  description = "The Redis port."
}

variable "container_tags" {
  type        = map(string)
  description = "A map of service names to their container tags."
}
