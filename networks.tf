
resource "docker_network" "nextcloud" {
  name   = var.network_name
  driver = "bridge"
}
