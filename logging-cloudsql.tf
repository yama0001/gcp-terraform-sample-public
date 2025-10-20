#####################################
# Logging CloudSQL
#####################################
resource "google_logging_metric" "logging-cloudsql-text_warning" {
  project      = "${var.PROJECT_ID}"
  provider    = google-beta
  name        = "cloudsql/text/warning"
  filter      = "resource.type=\"cloudsql_database\" severity>=ERROR \"Error\""
  description = "重大度:Error以上"

  metric_descriptor {
    metric_kind = "DELTA"
    value_type  = "INT64"
  }
}



