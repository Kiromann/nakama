output "cluster_name" {
  description = "Nama klaster kind yang aktif"
  value       = kind_cluster.nakama.name
}

output "cluster_endpoint" {
  description = "Endpoint API server Kubernetes"
  value       = kind_cluster.nakama.endpoint
}

output "managed_namespaces" {
  description = "Namespace yang berhasil dibuat oleh OpenTofu"
  value       = [for ns in kubernetes_namespace.env : ns.metadata[0].name]
}

output "github_repository_url" {
  description = "URL repositori GitHub yang dikelola"
  value       = github_repository.nakama.html_url
}
