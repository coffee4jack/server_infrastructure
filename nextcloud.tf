resource "docker_volume" "nextcloud_data" {
  name = "nextcloud_app_data"
}

resource "docker_image" "nextcloud" {
  name = "nextcloud:latest"
}

resource "docker_container" "nextcloud_app" {
  name       = "nextcloud-app"
  image      = docker_image.nextcloud.image_id
  restart    = "always"
  depends_on = [docker_container.nextcloud_db]

  networks_advanced {
    name = docker_network.nextcloud_net.name
  }

  ports {
    internal = 80
    external = var.nextcloud_port
  }

  volumes {
    volume_name    = docker_volume.nextcloud_data.name
    container_path = "/var/www/html"
  }

  env = [
    "POSTGRES_HOST=${docker_container.nextcloud_db.name}",
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "NEXTCLOUD_ADMIN_USER=${var.nextcloud_admin_user}",
    "NEXTCLOUD_ADMIN_PASSWORD=${var.nextcloud_admin_password}"
  ]
}