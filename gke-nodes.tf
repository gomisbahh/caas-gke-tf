locals {
  node_pools = [
    for pool in var.node_pools : merge(pool, {
      node_locations  = try(pool.node_locations, "${var.region}-a,${var.region}-b,${var.region}-c")
      service_account = try(pool.service_account, google_service_account.gke_caas_node_sa.email)
    })
  ]
}
