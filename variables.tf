variable "postgres_db" {
  description = "Nombre de la base de datos de Nextcloud"
  type        = string
  default     = "nextcloud"
}

variable "postgres_user" {
  description = "Usuario de PostgreSQL para Nextcloud"
  type        = string
  default     = "nextcloud"
}

variable "postgres_password" {
  description = "Password del usuario de PostgreSQL para Nextcloud"
  type        = string
  sensitive   = true
  default     = "Ocarina1@3"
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
  default     = "Ocarina1@3"
}

variable "nextcloud_port" {
  description = "Puerto externo para acceder a Nextcloud"
  type        = number
  default     = 8082
}

variable "nextcloud_trusted_domains" {
  description = "Lista ordenada de hosts autorizados en Nextcloud"
  type        = list(string)
  default = [
    # "localhost",
    # "192.168.1.13",
    "0.0.0.0/0",
  
  ]
}