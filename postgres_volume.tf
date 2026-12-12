
resource "docker_volume" "postgres" {
  name = var.postgres_volume_name
}
