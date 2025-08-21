id: task-5
title: "Local stack: Metrics and Grafana on Minikube"
status: "To Do"
depends_on: []
created: 2025-08-21
updated: 2025-08-21

## Description

Deploy kube-prometheus-stack (Prometheus, Alertmanager, Grafana, node-exporter, kube-state-metrics) into the `observability` namespace for the Local-Minimal profile. Pin chart versions, keep resource usage low, enable port-forward access to Grafana, and ensure metrics scrape targets are healthy.

Deliverable: working metrics stack with Grafana reachable locally and Prometheus scraping the cluster.

## Acceptance Criteria

- [ ] Helm values file created for kube-prometheus-stack:
  - [&#96;helm-values/kps.values.minikube.yaml&#96;](helm-values/kps.values.minikube.yaml:1)
- [ ] kube-prometheus-stack installed in namespace `observability`
  - [ ] Prometheus, Alertmanager, Grafana enabled
  - [ ] node-exporter and kube-state-metrics enabled
  - [ ] Prometheus retention set (e.g., 3d) suitable for local dev
  - [ ] Minimal resource requests/limits to fit typical Minikube profile
- [ ] Chart versions pinned and documented (values and README)
- [ ] Grafana accessible via port-forward (no Ingress) with working UI
- [ ] Prometheus targets show green for core components (kube-state-metrics, node-exporter, Kubernetes components)
- [ ] No external alert routes configured in this ticket (kept minimal)

## Out of Scope

- Grafana datasources provisioning and dashboards (handled in task-6)
- Alert rules for high CPU / pod restarts (handled in task-7)
- EKS overlays and S3 backends (handled later)

## Session History

<!-- Update as work progresses -->

## Decisions Made

- Prefer minimal retention and resources for fast local spin-up and low cost.
- Use port-forward to access Grafana in Local-Minimal profile.

## Files Modified

- Will create:
  - [&#96;helm-values/kps.values.minikube.yaml&#96;](helm-values/kps.values.minikube.yaml:1)

## Next Steps

- Proceed with [task-6 - Grafana provisioning: datasources and dashboards](backlog/tasks/task-6 - Grafana provisioning - datasources and dashboards.md).
- Then implement [task-7 - Basic alerts (pod restarts, high CPU)](backlog/tasks/task-7 - Basic alerts - pod restarts and high CPU.md).

## Notes

Example outcomes to verify:

- `kubectl -n observability port-forward svc/kube-prometheus-stack-grafana 3000:80` opens Grafana login.
- Prometheus `Targets` page shows healthy scrape status for default jobs.
