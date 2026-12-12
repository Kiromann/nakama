resource "kind_cluster" "nakama" {
  name           = var.cluster_name
  wait_for_ready = true

  kind_config {
    kind        = "Cluster"
    api_version = "kind.x-k8s.io/v1alpha4"

    node {
      role = "control-plane"

      extra_port_mappings {
        container_port = 30080
        host_port      = 8080
        protocol       = "TCP"
      }

      extra_port_mappings {
        container_port = 30350
        host_port      = 7350
        protocol       = "TCP"
      }
    }
  }
}

provider "kubernetes" {
  host                   = kind_cluster.nakama.endpoint
  client_certificate     = kind_cluster.nakama.client_certificate
  client_key             = kind_cluster.nakama.client_key
  cluster_ca_certificate = kind_cluster.nakama.cluster_ca_certificate
}

resource "kubernetes_namespace" "env" {
  for_each = toset(var.environments)

  metadata {
    name = each.value

    labels = {
      app        = "nakama"
      env        = each.value
      managed-by = "opentofu"
    }
  }

  depends_on = [kind_cluster.nakama]
}
