resource "google_compute_disk" "sample01-disk" {
  name = "sample01-disk"
  zone = "asia-east1-a"

  count = 1

  image = "projects/cos-cloud/global/images/cos-121-18867-90-38"                    #[Memo]Check Required
}




resource "google_compute_instance" "sample01-gce" {
  depends_on = [
    google_compute_disk.sample01-disk,
  ]

  machine_type = "n1-standard-2"
  name         = "sample01-gce"
  zone         = "asia-east1-a"

  boot_disk {
    source = google_compute_disk.sample01-disk[0].self_link
  }

  network_interface {
    subnetwork = "https://www.googleapis.com/compute/v1/projects/${var.PROJECT_ID}/regions/asia-east1/subnetworks/default"
    access_config {
    }
  }


  scheduling {


    automatic_restart   = false
    on_host_maintenance = "TERMINATE"
    preemptible         = true
  }

  tags = [
    "corporate-cluster",
    "http-server",
  ]

  lifecycle {
    ignore_changes = [metadata]
  }
}

