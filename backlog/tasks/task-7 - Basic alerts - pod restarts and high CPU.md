id: task-7
title: "Basic alerts: pod restarts and high CPU (Local-Minimal)"
status: "To Do"
depends_on: ["task-5", "task-6"]
created: 2025-08-21
updated: 2025-08-21

## Description

Implement minimal alerting for Local-Minimal using kube-prometheus-stack:

- Pod restart rate alert (e.g., restarts in last 5–15 minutes above threshold).
- High CPU usage alert (node and/or pod CPU usage sustained above threshold).

Ship alerts as PrometheusRule manifests or via values in kube-prometheus-stack so that Alertmanager receives the alerts (local only; no routes/webhooks in this ticket).

Deliverable: alert rules in place, visible as "Firing" in Prometheus/Alertmanager under induced conditions.

## Acceptance Criteria

- [ ] Alert rule definitions created and tracked:
  - [&#96;alerts/pod-restarts.yaml&#96;](alerts/pod-restarts.yaml:1)
  - [&#96;alerts/high-cpu.yaml&#96;](alerts/high-cpu.yaml:1)
- [ ] Rules are loaded by Prometheus (via kube-prometheus-stack):
  - [ ] Either embedded through [&#96;helm-values/kps.values.minikube.yaml&#96;](helm-values/kps.values.minikube.yaml:1) or applied as standalone PrometheusRule CRs in namespace `observability`
  - [ ] Rules appear in Prometheus UI under /rules
- [ ] Alert triggers verified locally:
  - [ ] Pod restart alert: simulate restarts and confirm alert transitions to Firing
  - [ ] High CPU alert: induce CPU load (e.g., busybox stress) and confirm alert fires
- [ ] Alertmanager UI shows the alerts when firing
- [ ] Thresholds documented and tuned for Minikube (avoid noisy defaults)

## Out of Scope

- External alert routes (Slack, Email, PagerDuty). Keep everything local.

## Session History

<!-- Update as work progresses -->

## Decisions Made

- Keep low signal-to-noise thresholds for a local demo while avoiding constant flapping.
- Prefer PrometheusRule CRs for portability; can switch to values if simpler for this environment.

## Files Modified

- Will create/update:
  - [&#96;alerts/pod-restarts.yaml&#96;](alerts/pod-restarts.yaml:1)
  - [&#96;alerts/high-cpu.yaml&#96;](alerts/high-cpu.yaml:1)
  - [&#96;helm-values/kps.values.minikube.yaml&#96;](helm-values/kps.values.minikube.yaml:1) if embedding rules

## Next Steps

- After alerts validated, proceed with [&#96;task-8 - Verification - smoke tests for logs and metrics&#96;](backlog/tasks/task-8 - Verification - smoke tests for logs and metrics.md).

## Notes

- Consider example queries:
  - Pod restarts (rate over 5m):
    - expr: sum by (pod, namespace) (increase(kube_pod_container_status_restarts_total[5m])) > 0
  - High CPU (node or pod):
    - expr: sum(rate(container_cpu_usage_seconds_total{container!="",container!="POD"}[5m])) by (pod, namespace) > 0.8
- Ensure label matching aligns with metrics exposed by kube-state-metrics and cAdvisor in kube-prometheus-stack.
