output "cluster_name" {
  description = "Cluster name"
  value       = module.gke.name
}

output "cluster_endpoint" {
  description = "Cluster endpoint"
  value       = module.gke.endpoint
  sensitive   = true
}

output "ca_certificate" {
  description = "Cluster CA certificate"
  value       = module.gke.ca_certificate
  sensitive   = true
}