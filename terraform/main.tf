terraform {
  required_version = ">= 1.5.0"
}

variable "namespace" {
  type    = string
  default = "observability"
}

resource "kubernetes_namespace" "observability" {
  metadata {
    name = var.namespace
    labels = {
      owner       = "observability"
      environment = "pilot"
    }
  }
}

# Extend this module by adding Helm releases for Grafana, Prometheus, Loki, Tempo, and OpenTelemetry Collector.
# Keep configs version controlled and use environment overlays for multi-site rollout.
