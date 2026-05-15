resource "google_compute_router" "router" {
  name    = "${var.network_name}-router"
  network = data.google_compute_network.vpc.id
  region  = var.region
  project = var.project_id

  bgp {
    asn               = var.router_bgp_asn
    advertise_mode    = "CUSTOM"
    advertised_groups = []

    # ONLY advertise the node network to the backbone
    advertised_ip_ranges {
      range       = var.node_primary_cidr
      description = "Routable Node Network"
    }
  }
}

resource "google_compute_router_nat" "nat" {
  name                               = "${var.network_name}-nat"
  router                             = google_compute_router.router.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
  project                            = var.project_id
}
