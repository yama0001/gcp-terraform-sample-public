resource "google_storage_bucket" "sample01-doc-storage" {
  name          = "${var.gcs-bucket-names-sample01-doc[var.PROJECT_ID]}"
  location      = "${var.STORAGE_LOCATION-ASIA-EAST1}"
  storage_class = "REGIONAL"
  project = "${var.PROJECT_ID}"
}

