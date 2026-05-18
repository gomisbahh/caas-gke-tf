module "gke" {
  # source = "./modules/terraform-google-kubernetes-engine/modules/safer-cluster"
  source  = "terraform-google-modules/kubernetes-engine/google//modules/safer-cluster"

  project_id        = var.project_id
  name              = var.cluster_name
  region            = var.region
  regional          = var.regional
  release_channel   = var.release_channel
  network           = data.google_compute_network.vpc.name
  subnetwork        = data.google_compute_subnetwork.subnet.name
  ip_range_pods     = var.ip_range_pods
  ip_range_services = var.ip_range_services

  deletion_protection = false # By default, it is NOT allowed to destroy the cluster by TF

  # Private Cluster with PSC setup
  enable_private_endpoint = var.enable_private_endpoint
  # master_ipv4_cidr_block is purposely omitted for PSC clusters (GKE 1.29+)

  master_authorized_networks = var.master_authorized_networks

  datapath_provider = var.datapath_provider # Dataplane V2
  gateway_api_channel = var.gateway_api_channel

  cluster_autoscaling = var.cluster_autoscaling

  add_cluster_firewall_rules     = var.add_cluster_firewall_rules
  grant_registry_access          = var.grant_registry_access
  compute_engine_service_account = google_service_account.gke_caas_node_sa.email

  monitoring_enable_managed_prometheus = var.monitoring_enable_managed_prometheus
  monitoring_enabled_components        = var.monitoring_enabled_components

  # We use node_pools defined in local variable in gke-nodes.tf to ensure they are managed within the module
  node_pools = local.node_pools

  depends_on = [
    google_project_service.container,
    google_project_service.compute
  ]
}
