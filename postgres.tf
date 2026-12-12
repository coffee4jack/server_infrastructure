resource "docker_volume" "db_data" {
  name = "nextcloud_db_data"
}

resource "docker_image" "postgres" {
  name = "postgres:16-alpine"
}

resource "docker_container" "nextcloud_db" {
  name    = "nextcloud-db"
  image   = docker_image.postgres.image_id
  restart = "always"

  networks_advanced {
    name = docker_network.nextcloud_net.name
  }

  volumes {
    volume_name    = docker_volume.db_data.name
    container_path = "/var/lib/postgresql/data"
  }

  env = [
    "POSTGRES_DB=${var.postgres_db}",
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}"
  ]
}