terraform {
  required_providers {
    grafana = { source = "grafana/grafana" }
  }
}

provider "grafana" {
  url             = var.grafana_url
  auth            = var.grafana_service_token
  sm_url          = "https://synthetic-monitoring-api-gb-south-1.grafana.net"
  sm_access_token = var.sm_access_token
}

resource "grafana_synthetic_monitoring_check" "website-uptime-check_http___51_21_195_129" {
  job     = "website-uptime-check"
  target  = "http://51.21.195.129"
  enabled = true
  probes  = [20]
  folder_uid = "grafana-synthetic-monitoring-app"
  settings {
    http {
      method              = "GET"
      fail_if_not_ssl     = false
      fail_if_ssl         = false
      ip_version          = "V4"
      no_follow_redirects = false
    }
  }
  frequency = 60000
  timeout   = 3000
}

resource "grafana_synthetic_monitoring_check_alerts" "website-uptime-check_http___51_21_195_129" {
  check_id = "14801"
  alerts = [
    {
      name        = "ProbeFailedExecutionsTooHigh"
      threshold   = 1
      period      = "5m"
      runbook_url = ""
    }
  ]
}
