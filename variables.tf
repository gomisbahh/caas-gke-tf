variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = "braided-tracker-464114-g8"
}

variable "region" {
  description = "The GCP region"
  type        = string
  default     = "us-central1"
}

variable "network_name" {
  description = "The name of the VPC network"
  type        = string
  default     = "gke-vpc"
}

variable "subnet_name" {
  description = "The name of the subnet"
  type        = string
  default     = "gke-subnet"
}

variable "node_primary_cidr" {
  description = "Primary CIDR for the nodes"
  type        = string
  default     = "10.0.0.0/8"
}

variable "ip_range_pods" {
  description = "Name of the secondary range for pods"
  type        = string
  default     = "pods-range"
}

variable "ip_range_services" {
  description = "Name of the secondary range for services"
  type        = string
  default     = "services-range"
}

variable "cluster_name" {
  description = "The name of the GKE cluster"
  type        = string
  default     = "safer-gke-cluster"
}

variable "pods_ipv4_cidr_block" {
  description = "The CIDR block for pods"
  type        = string
  default     = "100.64.0.0/10"
}

variable "services_ipv4_cidr_block" {
  description = "The CIDR block for services"
  type        = string
  default     = "10.1.0.0/20"
}

variable "router_bgp_asn" {
  description = "The BGP ASN for the router"
  type        = number
  default     = 64514
}

variable "regional" {
  description = "Whether the cluster is regional"
  type        = bool
  default     = true
}

variable "enable_private_endpoint" {
  description = "Enable private endpoint in GKE"
  type        = bool
  default     = true
}

variable "master_authorized_networks" {
  description = "List of master authorized networks"
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = [
    {
      cidr_block   = "10.0.0.0/8"
      display_name = "Corporate WAN"
    }
  ]
}

variable "datapath_provider" {
  description = "The datapath provider for GKE"
  type        = string
  default     = "ADVANCED_DATAPATH"
}

variable "cluster_autoscaling" {
  description = "Cluster autoscaling configuration"
  type = object({
    enabled             = bool
    autoscaling_profile = string
    max_cpu_cores       = number
    min_cpu_cores       = number
    max_memory_gb       = number
    min_memory_gb       = number
    gpu_resources = list(object({
      resource_type = string
      minimum       = number
      maximum       = number
    }))
    auto_repair  = bool
    auto_upgrade = bool
  })
  default = {
    enabled             = true
    autoscaling_profile = "OPTIMIZE_UTILIZATION"
    max_cpu_cores       = 100
    min_cpu_cores       = 1
    max_memory_gb       = 1000
    min_memory_gb       = 1
    gpu_resources       = []
    auto_repair         = true
    auto_upgrade        = true
  }
}

variable "add_cluster_firewall_rules" {
  description = "Whether to add cluster firewall rules"
  type        = bool
  default     = true
}

variable "grant_registry_access" {
  description = "Whether to grant registry access to GKE nodes"
  type        = bool
  default     = true
}

variable "node_pools" {
  description = "List of node pools"
  type        = list(any)
  default = [
    {
      name               = "default-pool"
      machine_type       = "e2-standard-4"
      min_count          = 1
      max_count          = 5
      local_ssd_count    = 0
      spot               = true
      disk_size_gb       = 100
      disk_type          = "pd-standard"
      image_type         = "COS_CONTAINERD"
      enable_gcfs        = false
      enable_gvnic       = false
      logging_variant    = "DEFAULT"
      auto_repair        = true
      auto_upgrade       = true
      preemptible        = false
      initial_node_count = 2
    }
  ]
}
