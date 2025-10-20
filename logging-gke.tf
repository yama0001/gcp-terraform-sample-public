#####################################
# Logging GKE for Pods
#####################################
resource "google_logging_metric" "logging-k8s_pods-filtering_message_failed" {
  project      = "${var.PROJECT_ID}"
  provider    = google-beta
  name        = "k8s_pods/filtering_message/failed"
  filter      = "resource.type=k8s_pod AND severity>=ERROR"
  description = "重大度:Error以上"

  metric_descriptor {
    metric_kind = "DELTA"
    value_type  = "INT64"
  }
}
