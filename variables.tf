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

variable "kubernetes_version" {
  type        = string
  description = "The Kubernetes version of the masters. If set to 'latest' it will pull latest available version in the selected region. The module enforces certain minimum versions to ensure that specific features are available. "
  default     = null
}

variable "release_channel" {
  type        = string
  description = "The release channel of this cluster. Accepted values are `UNSPECIFIED`, `RAPID`, `REGULAR` and `STABLE`. Defaults to `REGULAR`."
  default     = "STABLE"
}

variable "gateway_api_channel" {
  type        = string
  description = "The gateway api channel of this cluster. Accepted values are `CHANNEL_STANDARD` and `CHANNEL_DISABLED`."
  default     = null
}

variable "maintenance_start_time" {
  type        = string
  description = "Time window specified for daily maintenance operations in RFC3339 format"
  default     = "05:00"
}

variable "maintenance_exclusions" {
  type        = list(object({ name = string, start_time = string, end_time = string, exclusion_scope = string }))
  description = "List of maintenance exclusions. A cluster can have up to three"
  default     = []
}

variable "maintenance_end_time" {
  type        = string
  description = "Time window specified for recurring maintenance operations in RFC3339 format"
  default     = ""
}

variable "maintenance_recurrence" {
  type        = string
  description = "Frequency of the recurring maintenance window in RFC5545 format."
  default     = ""
}

variable "monitoring_enable_managed_prometheus" {
  type        = bool
  description = "(Beta) Configuration for Managed Service for Prometheus. Whether or not the managed collection is enabled."
  default     = false
}

variable "monitoring_enable_observability_metrics" {
  type        = bool
  description = "Whether or not the advanced datapath metrics are enabled."
  default     = false
}

variable "monitoring_enable_observability_relay" {
  type        = bool
  description = "Whether or not the advanced datapath relay is enabled."
  default     = false
}

variable "monitoring_enabled_components" {
  type        = list(string)
  description = "List of services to monitor: SYSTEM_COMPONENTS, APISERVER, SCHEDULER, CONTROLLER_MANAGER, WORKLOADS. Empty list is default GKE configuration."
  default     = []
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
    enable_secure_boot = true
    enable_integrity_monitoring = true
    auto_repair         = true
    auto_upgrade        = true
  }
}

variable "add_cluster_firewall_rules" {
  description = "Whether to add cluster firewall rules"
  type        = bool
  default     = false
}

variable "create_service_account" {
  type        = bool
  description = "Defines if service account specified to run nodes should be created. Explicitly set to false if var.compute_engine_service_account is set to avoid 'value depends on resource attributes that cannot be determined until apply' errors."
  default     = false
}

variable "gke_backup_agent_config" {
  type        = bool
  description = "(Beta) Whether Backup for GKE agent is enabled for this cluster."
  default     = false
}

variable "grant_registry_access" {
  description = "Whether to grant registry access to GKE nodes"
  type        = bool
  default     = true
}

variable "disable_default_snat" {
  type        = bool
  description = "Whether to disable the default SNAT to support the private use of public IP addresses"
  default     = false
}

variable "deletion_protection" {
  type        = bool
  description = "Whether or not to allow Terraform to destroy the cluster."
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
      enable_secure_boot = true
      enable_integrity_monitoring = true
      initial_node_count = 2
    }
  ]
}

variable "managed_opentelemetry_config" {
  type = object({
    scope = string
  })
  description = "The Managed OpenTelemetry infrastructure execution block configuration. Available options include SCOPE_UNSPECIFIED, NONE, and COLLECTION_AND_INSTRUMENTATION_COMPONENTS."
  
  default = {
    scope = "COLLECTION_AND_INSTRUMENTATION_COMPONENTS"
  }
}
