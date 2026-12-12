variable "postgres_db" {
  description = "Nombre de la base de datos de Nextcloud"
  type        = string
  default     = "nextcloud"
}

variable "postgres_user" {
  description = "Usuario de PostgreSQL"
  type        = string
  default     = "nextcloud"
}

variable "postgres_password" {
  description = "Contraseña de PostgreSQL"
  type        = string
  sensitive   = true
}

variable "nextcloud_admin_user" {
  description = "Usuario administrador inicial de Nextcloud"
  type        = string
  default     = "admin"
}

variable "nextcloud_admin_password" {
  description = "Contraseña del administrador inicial de Nextcloud"
  type        = string
  sensitive   = true
}

variable "nextcloud_port" {
  description = "Puerto externo para acceder a Nextcloud"
  type        = number
  default     = 8080
}