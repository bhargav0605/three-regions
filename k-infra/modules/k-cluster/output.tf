output "cluster_name" {
  description = "Name of the cluster"
  value       = kind_cluster.frankfurt.name
}

output "endpoint" {
  description = "API address that ArgoCD connects to"
  value       = kind_cluster.frankfurt.endpoint
}

output "context" {
  description = "Context name to use with kubectl"
  value       = "kind-${kind_cluster.frankfurt.name}"
}
