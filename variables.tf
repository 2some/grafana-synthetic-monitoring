variable "grafana_url" {
  description = "Grafana Cloud instance URL"
  type        = string
}

variable "grafana_service_token" {
  description = "Grafana service account token"
  type        = string
  sensitive   = true
}

variable "sm_access_token" {
  description = "Synthetic Monitoring access token"
  type        = string
  sensitive   = true
}