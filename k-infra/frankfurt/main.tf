module "frankfurt-cluster" {
  source = "../modules/k-cluster"

  name                  = var.name
  api_server_ip_address = var.api_server_ip_address
  worker_zones          = var.worker_zones
  port_mappings         = var.port_mappings
}
