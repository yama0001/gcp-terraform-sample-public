#####################################
# sample01-app-nodepool
#####################################
resource "google_container_node_pool" "sample01-app-nodepool" {
  provider   = google
  depends_on = [google_container_cluster.sample01-app-cluster]

  count = 1


  cluster   = google_container_cluster.sample01-app-cluster[0].name
  name      = "${var.GKE_NODEPOOL_NAME}"


  project = "${var.PROJECT_ID}"
  location = "${var.LOCATION}"
  node_locations     = "${var.REGIONS_APP}"


  autoscaling {     # Check Required
    min_node_count = 1
    max_node_count = 1
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  node_config {
    disk_size_gb    = "${var.NODEPOOL_DISK_SIZE_GB}"
    disk_type       = "pd-standard"
    image_type      =  "cos_containerd"       #cosは不可  #Check Required

    local_ssd_count = "0"
    machine_type    = "${var.GKE_MACHINE_TYPE[var.PROJECT_ID]}"

    metadata = {
      disable-legacy-endpoints = "true"
    }

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]




    preemptible     = true
    # service_account = google_service_account.gke-app-cluster.email
    # service_account = "${var.GKE_SERVICE_ACCOUNT}"
  }

  upgrade_settings {
    max_surge       = 1
    max_unavailable = 0
  }
}

