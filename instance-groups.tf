resource "google_compute_region_instance_group_manager" "sample01-app" {
  depends_on = [
    google_compute_instance_template.sample01-app,
  ]

  count = 0

  base_instance_name = "sample01-app"
  name               = "sample01-app"
  project = "${var.PROJECT_ID}"
  region             = "asia-east1"
  target_size        = 0

  lifecycle {
    create_before_destroy = true
  }

  version {
    instance_template = "https://www.googleapis.com/compute/v1/projects/${var.PROJECT_ID}/global/instanceTemplates/sample01-app"
  }
}


resource "google_compute_instance_group_manager" "sample01-batch" {
  depends_on = [google_compute_instance_template.sample01-batch]

  count = 1

  base_instance_name = "sample01-batch"
  name               = "sample01-batch"
  zone               = "asia-east1-a"
  target_size        = 1

  lifecycle {
    create_before_destroy = true
  }

  version {
    instance_template = google_compute_instance_template.sample01-batch[0].self_link
  }
}
