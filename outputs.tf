
output "nextcloud_url" {
  description = "Nextcloud web interface"
  value       = "http://localhost:${var.nextcloud_host_port}"
}

output "nextcloud_container_name" {
  value = docker_container.nextcloud.name
}

output "postgres_container_name" {
  value = docker_container.postgres.name
}
