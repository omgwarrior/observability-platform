# Runbook: Telemetry Ingestion Troubleshooting

## Symptoms
- Logs missing from Loki
- Metrics missing from Prometheus
- Traces missing from Tempo
- Grafana panels show no data

## First Checks
1. Confirm collector pods are running.
   kubectl -n observability get pods
2. Check OpenTelemetry Collector logs.
   kubectl -n observability logs ds/otel-collector-agent
3. Validate endpoints for Prometheus, Loki, and Tempo.
4. Confirm DNS resolution and network policy allow traffic.

## OpenTelemetry Collector Checks
- Verify receivers are listening on 4317/4318.
- Confirm processors are not dropping required data.
- Check exporter failures in collector metrics.
- Review memory limiter and batch settings under load.

## Loki Checks
- Avoid high-cardinality labels such as request_id, user_id, session_id.
- Confirm logs are structured JSON where possible.
- Verify tenant and endpoint configuration.

## Prometheus Checks
- Review /targets and confirm scrape health.
- Confirm Kubernetes service discovery labels are correct.
- Tune scrape intervals for high-volume targets.

## Escalation Data to Capture
- Collector configuration
- Pod logs
- Network policy
- Recent deployment changes
- Sample telemetry payload
