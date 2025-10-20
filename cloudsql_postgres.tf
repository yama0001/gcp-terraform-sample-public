#####################################
# PostgreSQL DB
#####################################
resource "google_sql_database_instance" "verif-tf01-postgredb01" {
  count = 1

  name    = "${var.DB_NAME}"
  database_version = "${var.DB_VEERSION}"
  region           = "${var.DB_REGION}"
  #project          = terraform.workspace
  project = "${var.PROJECT_ID}"


  settings {
    #tier             = "${var.DB_TIER}"
    tier = "${var.DB_TIER[var.PROJECT_ID]}"


    disk_autoresize  = true
    disk_type        = "PD_SSD"
    pricing_plan     = "PER_USE"

    ip_configuration {
      ipv4_enabled    = true
      private_network = "projects/${var.PROJECT_ID}/global/networks/default"

    }

    location_preference {
      zone = "asia-northeast1-a"
    }

    maintenance_window {
      update_track = "stable"
      hour         = 20
      day          = 5
    }

    database_flags {
      name  = "group_concat_max_len"
      value = "10000000"
    }

    backup_configuration {
      binary_log_enabled = true
      enabled            = true
      start_time         = "17:00"
    }
  }

  lifecycle {
    ignore_changes = [name]
  }
}

