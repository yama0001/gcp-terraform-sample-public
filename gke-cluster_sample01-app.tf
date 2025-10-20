#####################################
# sample01-app
#####################################
resource "google_container_cluster" "sample01-app-cluster" {
  count = 1


  provider = google
  project = "${var.PROJECT_ID}"
  name    = "${var.GKE_NAME}"

  network                  = "projects/${var.PROJECT_ID}/global/networks/default"
  subnetwork               = "projects/${var.PROJECT_ID}/regions/${var.LOCATION}/subnetworks/default"
  
  #network    = google_compute_network.vpc-gke.self_link
  #subnetwork = google_compute_subnetwork.subnet-gke.self_link



  location    = "${var.LOCATION}"
  node_locations = "${var.REGIONS_APP}"

  initial_node_count       = 1
  remove_default_node_pool = true
  monitoring_service       = "monitoring.googleapis.com/kubernetes"
  logging_service          = "logging.googleapis.com/kubernetes"

  release_channel {
    channel = "REGULAR"
  }

 # master_authorized_networks_config {
 #   cidr_blocks {
 #     display_name = "${var.NETWORK_PUBLIC_DISPLAY_NAME}"
 #     cidr_block   = "${var.NETWORK_PUBLIC_CIDER}"
 #   }
 # }



  addons_config {
    http_load_balancing {
      disabled = false
    }

    horizontal_pod_autoscaling {
      disabled = false
    }

    network_policy_config {
      disabled = true
    }
  }

  ip_allocation_policy {
    cluster_ipv4_cidr_block  = "10.16.0.0/14"
    services_ipv4_cidr_block = "10.20.0.0/20"
  }

  maintenance_policy {
    daily_maintenance_window {
      start_time = "18:00"
    }
  }

  network_policy {
    enabled = false
  }

  lifecycle {
    create_before_destroy = true
  }

  vertical_pod_autoscaling {
    enabled = true
  }
}

