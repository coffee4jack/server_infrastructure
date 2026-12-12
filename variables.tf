
variable "docker_host" {
  description = "Docker daemon endpoint"
  type        = string
  default     = "unix:///var/run/docker.sock"
}

variable "network_name" {
  description = "Docker network name"
  type        = string
  default     = "nextcloud-network"
}

variable "nextcloud_container_name" {
  description = "Nextcloud container name"
  type        = string
  default     = "nextcloud"
}

variable "nextcloud_image" {
  description = "Nextcloud Docker image"
  type        = string
  default     = "nextcloud:apache"
}

variable "nextcloud_host_port" {
  description = "Host port"
  type        = number
  default     = 8082
}

variable "nextcloud_container_port" {
  description = "Container port"
  type        = number
  default     = 80
}

variable "nextcloud_volume_name" {
  description = "Nextcloud persistent volume"
  type        = string
  default     = "nextcloud-html"
}

variable "nextcloud_admin_user" {
  description = "Nextcloud administrator"
  type        = string
  default     = "admin"
}

variable "nextcloud_admin_password" {
  description = "Nextcloud administrator password"
  type        = string
  sensitive   = true
}

variable "postgres_container_name" {
  description = "PostgreSQL container name"
  type        = string
  default     = "nextcloud-postgres"
}

variable "postgres_image" {
  description = "PostgreSQL image"
  type        = string
  default     = "postgres:16-alpine"
}

variable "postgres_db" {
  description = "Database name"
  type        = string
  default     = "nextcloud"
}

variable "postgres_user" {
  description = "Database user"
  type        = string
  default     = "nextcloud"
}

variable "postgres_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "postgres_volume_name" {
  description = "PostgreSQL persistent volume"
  type        = string
  default     = "nextcloud-postgres-data"
}

variable "restart_policy" {
  description = "Container restart policy"
  type        = string
  default     = "unless-stopped"
}
