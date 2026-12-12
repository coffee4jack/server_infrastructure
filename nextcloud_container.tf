
resource "docker_image" "nextcloud" {
  name         = var.nextcloud_image
  keep_locally = true
}

resource "docker_container" "nextcloud" {
  name  = var.nextcloud_container_name
  image = docker_image.nextcloud.image_id

  restart = var.restart_policy

  env = [
    "POSTGRES_HOST=${var.postgres_container_name}",
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "NEXTCLOUD_ADMIN_USER=${var.nextcloud_admin_user}",
    "NEXTCLOUD_ADMIN_PASSWORD=${var.nextcloud_admin_password}"
  ]

  ports {
    internal = var.nextcloud_container_port
    external = var.nextcloud_host_port
  }

  volumes {
    volume_name    = docker_volume.nextcloud.name
    container_path = "/var/www/html"
  }

  networks_advanced {
    name = docker_network.nextcloud.name
  }

  depends_on = [
    docker_container.postgres
  ]
}
