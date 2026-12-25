resource "kind_cluster" "frankfurt" {
  name           = var.name
  wait_for_ready = true

  kind_config {
    kind        = "Cluster"
    api_version = "kind.x-k8s.io/v1alpha4"

    networking {
      api_server_address = var.api_server_ip_address
      api_server_port    = 6445
    }

    node {
      role = "control-plane"
      labels = {
        "topology.kubernetes.io/region" = var.name
      }

      dynamic "extra_port_mappings" {
        for_each = var.port_mappings
        content {
          host_port      = extra_port_mappings.key
          container_port = extra_port_mappings.value
          listen_address = "127.0.0.1"
        }
      }
    }

    dynamic "node" {
      for_each = var.worker_zones
      content {
        role = "worker"
        labels = {
          "topology.kubernetes.io/region" = "${var.name}"
          "topology.kubernetes.io/zone"   = "${var.name}-${node.value}"
        }
      }
    }
  }
}
