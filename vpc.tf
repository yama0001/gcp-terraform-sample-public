# VPC
resource "google_compute_network" "sample01-vpc" {
  name                    = "sample01-vpc"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

