# Runbook: Alert Tuning and Noise Reduction

## Objective
Reduce false positives and focus alerts on customer-impacting symptoms.

## Process
1. Inventory current alerts from Splunk, LogicMonitor, or existing tools.
2. Classify alerts by severity and business impact.
3. Map alerts to golden signals: latency, traffic, errors, saturation.
4. Replace static thresholds with SLO-based alerting where possible.
5. Add for: durations to prevent short spikes from paging.
6. Route alerts by service ownership and severity.

## Examples
- Page on sustained 5xx error rate, not one-off errors.
- Warn on rising p95 latency before customer impact.
- Track collector exporter failures as telemetry platform health signals.
