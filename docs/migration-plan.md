# Observability Migration Plan

## Phase 1: Discovery
- Inventory telemetry sources, dashboards, alerts, owners, and retention requirements.
- Identify high-value telemetry for the 200-hour pilot.

## Phase 2: Build
- Deploy OpenTelemetry collectors.
- Configure Prometheus, Loki, Tempo, and Grafana data sources.
- Establish naming and labeling standards.

## Phase 3: Parallel Validation
- Run legacy and Grafana stack in parallel.
- Compare log counts, metric samples, dashboard outputs, and alert behavior.

## Phase 4: Cutover
- Move pilot service dashboards and alerts into Grafana.
- Keep rollback path to legacy platform until parity is validated.

## Phase 5: Handoff
- Deliver runbooks, diagrams, configs, dashboards, and lessons learned.
