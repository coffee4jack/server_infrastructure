output "nextcloud_url" {
  description = "URL local para abrir Nextcloud"
  value       = "http://localhost:${var.nextcloud_port}"
}

output "nextcloud_container" {
  description = "Nombre del contenedor de Nextcloud"
  value       = docker_container.nextcloud_app.name
}

output "postgres_container" {
  description = "Nombre del contenedor de PostgreSQL"
  value       = docker_container.nextcloud_db.name
}

output "volumes" {
  description = "Volúmenes persistentes creados"
  value = {
    nextcloud = docker_volume.nextcloud_data.name
    postgres  = docker_volume.db_data.name
  }
}
